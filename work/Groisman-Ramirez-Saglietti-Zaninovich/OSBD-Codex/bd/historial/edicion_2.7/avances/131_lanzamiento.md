# 131 · Una punta común, todos los horizontes y una banda de direcciones

15 de diciembre de 2026, versión 1. BD bilateral clásico en tiempos bilaterales, misma adhesión lateral y relojes Poisson independientes unitarios en toda $\mathbb Z$ incluso en los retornos. Usamos 001 v2 §1, 109 v1 §2, 124 v1 §§1–4 y 128 v1 §1 con §6. Para la última aplicación con entrada aleatoria usamos 007 v2 §1, 125 v1 §1, 129 v1 §§1 y 7 y 130 v1 §1. El argumento refuerza 123 v1 §4 y la adenda de revisiones/123.md. La conclusión de existencia de dirección también se plantea en revisiones/horizonte_multiple.md §20. Aquí no usamos cociclos.

## 1. Uniformidad en el horizonte final

Fijamos un lanzamiento $(x,t)$, una duración local $s\ge1$, una velocidad $c$ en un compacto de $(-1,1)$, el precio dual $q=R(c)$ y una constante $A\ge1$. Usamos $\epsilon=+1$ para recorridos desde el lanzamiento hacia el futuro, $\epsilon=-1$ para recorridos hacia el lanzamiento desde el pasado. En ambos casos se evalúan trayectorias en el orden físico creciente, con las marcas del intervalo abierto por la izquierda. Escribimos $X(u)$ para la posición a fecha $t+\epsilon u$, con $X(0)=x$, y $Z(u)$ para el premio corregido del tramo de edad entre cero y $u$,
$$
                 Z(u)=Q(u)+q\epsilon(X(u)-x)-u v(q),
$$
donde $Q$ cuenta las permanencias en ese tramo. No se aplica una regla de saltos invertida.

Consideramos todas las trayectorias de duración $L\ge s$, déficit $E$ respecto del óptimo entre sus puntas y velocidad física $c'=\epsilon(X(L)-x)/L$ en la banda
$$
                          |c'-c|\le A s^{-1/3}.
 \tag{950}
$$
Para cada $m\ge1$, con fallo $\le C e^{-d m}$ valen simultáneamente para ambas orientaciones, todas esas trayectorias y $0\le u\le s$,
$$
 \begin{aligned}
  |X(u)-x-\epsilon cu|
       &\le C\left(s^{2/3}m^{1/3}+\sqrt{sE}+m+E\right),\\
  |Z(u)|&\le C\left(s^{1/3}m^{2/3}+m+E\right).
 \end{aligned}
 \tag{951}
$$
Las constantes dependen sólo del compacto y $A$. El lanzamiento y los parámetros son deterministas. El horizonte, los dos cortes y la elección de la trayectoria pueden usar las marcas dentro de esas restricciones. Los límites laterales en los cortes interiores se incluyen por aproximación. La ausencia de un coste de orden $\log(L/s)$ distingue (951) de una aplicación directa de (945).

## 2. Desvío de una cuerda a cualquier velocidad próxima

Fijamos un margen $r_0>0$ para que $|v_1-c|\le2r_0$ implique que $v_1$ está en un compacto de $(-1,1)$ con precios duales en un compacto interior, por (931) y 109 §2. Sean
$$
        h_j=2^j s,\qquad j=0,1,\ldots .
$$
Para cada $l\in[h_j,2h_j]$ con otra punta $X(l)$ llamemos $v_l=\epsilon(X(l)-x)/l$ y
$$
       w_l=h_j^{1/3}|v_l-c|,\qquad
       P_j(l)=m+j+\log(2+w_l)+ E^{3/2}/\sqrt{h_j}.
$$
En estos ensayos $E$ puede ser cualquier cota superior del déficit entre esas dos puntas. Para $|v_l-c|\le r_0$ y $P_j(l)\le\eta h_j$ con $\eta$ pequeño fijo tenemos, simultáneamente salvo el fallo anunciado,
$$
   \sup_{0\le u\le l}|X(u)-x-\epsilon v_l u|
                       \le C h_j^{2/3}P_j(l)^{1/3}.
 \tag{952}
$$

En efecto se prueban velocidades $c_k=c+k h_j^{-1/3}$ en el margen ampliado, con $k\in\mathbb Z$. En la losa de duración $2h_j$ desde o hasta la punta fija, usamos (907)–(908) en la ventana centrada en la recta por la punta con velocidad $c_k$, precio dual $q_k$, ancho de parámetro fijo $4$ y separación relativa $1/2$. Para cada $k$ probamos niveles
$$
             r=D\,2^i(m+j+\log(2+|k|)),\quad i\ge0
$$
hasta $r\le 2c_0 h_j$. Tomando $D$ suficientemente grande se suman $C e^{-dr}$ sobre $i,j,k$ con coste $\le C'e^{-d'm}$. Una vez fijado $D$ elegimos $\eta$.

Para una consulta elegimos $c_k$ más próximo a $v_l$. Ambos extremos quedan en la ventana y $|k|\le w_l+1$. Usamos el primer nivel que cubra $E^{3/2}/\sqrt{h_j}$. Está disponible pues $r\le C_D P_j(l)$ para este nivel y $P_j(l)\le\eta h_j$. El déficit no cambia al cambiar de precio y $E\le h_j^{1/3}r^{2/3}$. Por (908) el valor total al precio $q_k$ está entre $\pm C h_j^{1/3}r^{2/3}$. Por (907) el diámetro transversal queda acotado por $C h_j^{2/3}r^{1/3}$. También se obtiene que el premio a $q_k$ en cualquier prefijo o sufijo tiene módulo $\le C h_j^{1/3}r^{2/3}$, pues cada uno tiene una punta en la ventana y sus premios se suman al total. Al incluir la diferencia entre la cuerda y el eje de precio $q_k$ queda (952).

## 3. Eliminar la pérdida en el precio de la cuerda

Pongamos $N_j=m+j+E^{3/2}/\sqrt{h_j}$. Basta tratar $N_0\le\eta_1 s$ con $\eta_1$ muy pequeño. En otro caso $s\le C_{\eta_1}(m+E)$ y, salvo fallo $\le C e^{-d m}$, el cono desde o hacia la punta durante $s$ da un largo máximo $\le C(s+m)$, que basta para (951).

Para $2^J s\le L<2^{J+1}s$, sea $l_j=2^{j-J} L$, $0\le j\le J$. Escribamos $v_j=v_{l_j}$ y
$$
                       a_j=h_j^{1/3}|v_j-c'|.
$$
Se tiene $a_J=0$ y por (950) $w_{l_j}\le a_j+A2^{j/3}$.
Siempre que $|v_j-c|\le r_0$, la condición sobre $P_j(l_j)$ de §2 vale automáticamente para $\eta_1$ pequeño. En efecto
$$
       \frac{N_j}{h_j}\le 2\eta_1,\qquad
       \frac{\log(2+w_{l_j})}{h_j}
          \le\frac{\log(2+r_0h_j^{1/3})}{h_j},
                  \qquad h_j\ge s\ge1/\eta_1 .
$$
El déficit de cada restricción está acotado por $E$ por sustitución. Por (952) en el punto medio de $l_j$,
$$
      a_{j-1}\le 2^{-1/3}a_j+
               C_A\{N_j+\log(2+a_j)\}^{1/3}
                    \qquad(j\ge1)
 \tag{953}
$$
cuando $v_j$ está en el margen. Aquí se usó que $\log(2+w_{l_j})\le C_A(1+j)+\log(2+a_j)$.

Si el margen rige para $j=i+1,\ldots,J$, sea
$$
                   B=\max_{i\le j\le J} a_j/N_j^{1/3}.
$$
En ese rango $\log(2+a_j)\le C N_j+\log(2+B)$ y $N_{j+k}\le N_j+k$ para $k\ge0$. Iterando (953) desde $a_J=0$, para $i\le j<J$,
$$
 \frac{a_j}{N_j^{1/3}}
       \le C_A\sum_{k=1}^{J-j} 2^{-(k-1)/3}
                   (1+k+\log(2+B))^{1/3}.
$$
Por tanto $B\le C'_A(1+\log(2+B))^{1/3}$ y $B\le C''_A$ independientemente de $i,J,s$. En particular
$$
              |v_i-c|\le A s^{-1/3}+C''_A(N_i/h_i)^{1/3}<r_0
$$
tomando $\eta_1$ suficientemente pequeño. El margen vale ya para $v_J=c'$, luego desciende a todos los niveles. En esta elección las constantes de (953) y de la suma son anteriores a $\eta_1$.

En $j=0$ queda $P_0(l_0)\le C_A N_0$, con $s\le l_0<2s$. Por (952) y $|v_0-c|\le C_A s^{-1/3}N_0^{1/3}$ se tiene la cota de posición. El precio $q_k$ que usa §2 en ese nivel satisface $|q_k-q|\le C_A s^{-1/3}N_0^{1/3}$ por (793). En cada tramo contiguo al lanzamiento de largo $u\le s$, cambiar de $q_k$ a $q$ cuesta en el premio a lo sumo
$$
 |q_k-q|\,|\epsilon(X(u)-x)-cu|+C u |q_k-q|^2
               \le C_A s^{1/3}N_0^{2/3}.
$$
Se aplica la cota de prefijos y sufijos del final de §2 y se obtiene (951).

## 4. Colas locales y rayos

En las condiciones de §1 consideremos todas las geodésicas de (950) a todos los horizontes $L\ge s$ y todos los arcos de edad $0\le u\le s$. Sean $U_s,V_s$ los supremos respectivos del módulo del desvío y del premio corregido de (951). Para $w>0$,
$$
 \begin{aligned}
 \mathbb P(U_s>w)&\le C\exp\{-d\min(w^3/s^2,w)\},\\
 \mathbb P(V_s>w)&\le C\exp\{-d\min(w^{3/2}/\sqrt s,w)\}.
 \end{aligned}
 \tag{954}
$$
Es la sustitución en (951) con $E=0$, ampliando la constante para los umbrales pequeños. Los sucesos de control son medibles por las ventanas numerables de §2 y los conos. Para los supremos se puede agotar por horizontes enteros y cajas. Dentro de cada una las listas son finitas, la optimalidad entre puntas fijas se decide entre marcas y se prueba la pertenencia a (950) y los excesos por desigualdades lineales en los tiempos.

Para una semilla y una llegada prescritas de velocidad $c$, la cota vale en toda porción de duración $s$ adyacente a cualquiera de las dos puntas, hasta $s=T$ inclusive. El supremo es cero si no hay acceso. En particular no hay que pagar una suma logarítmica si se mira sólo una punta. Las mismas cotas se aplican simultáneamente a los primeros $s$ de cualquier rayo geodésico desde el lanzamiento que tenga una dirección de acumulación estrictamente dentro de la banda de (950). Basta restringir a un horizonte suficientemente largo con velocidad en la banda. Aquí un rayo es una trayectoria hacia edades ilimitadas cuyas restricciones finitas son óptimas entre sus puntas.

Casi seguramente **todo rayo tiene dirección** en $[-1,1]$, con signo de velocidad siempre en tiempo físico creciente. Para verlo tomemos primero el lanzamiento fijo, un compacto de velocidades interiores y para $s=2^k$ una malla de paso $s^{-1/3}$ en ese compacto ligeramente ampliado, con $A=3$. Usamos (951) a $m=C_2\log(2+s)$ con $C_2$ grande para pagar la unión sobre la malla y sumar en $k$. Casi seguramente son válidas todas esas pruebas desde un nivel finito en adelante. Si un rayo tiene una velocidad de acumulación $c$ en el compacto, para cada $s$ de la sucesión su restricción a alguno de los horizontes de acumulación entra en la banda de la malla más próxima a $c$. Por tanto
$$
         \sup_{0\le u\le s}|X(u)-x-\epsilon cu|
                   \le C s^{2/3}\log^{1/3}(2+s)
 \tag{955}
$$
eventualmente, lo que implica convergencia a $c$. Por los dos alcances de Poisson todas las velocidades de acumulación están en $[-1,1]$. Si hubiese dos distintas, habría una interior por continuidad entre saltos y tamaño de salto de la velocidad $\le1/u$. Al agotar los compactos se obtiene la afirmación. Basta intersectar los sucesos de probabilidad uno para filas y fechas enteras. Un rayo de lanzamiento arbitrario se restringe desde la primera edad en que cruza una fecha entera, sin cambiar sus velocidades de acumulación. No se afirma una cota de la forma (955) en los propios frentes.

## 5. La llegada desde una entrada libre

Para (954) en la punta de llegada también se puede usar la entrada de recta de precio $q$ y edad previa determinista arbitraria o el equilibrio minimizante de gradiente medio $q$, independientemente de los relojes posteriores. Aquí se fija una duración $T\ge s$ y se toman todas las óptimas a la llegada $(x,t)$, sin restricción de velocidad. Es la misma estimación de cola, uniforme en $T$, sin exigir simultaneidad sobre edades iniciales. En efecto al cortar $s$ antes de la llegada, las restricciones son óptimas para la nueva entrada, que pertenece a la misma clase por evolución y estacionariedad. El premio del sufijo no incluye la altura inicial. Por (915) con el refuerzo de 129 §7, en la losa de duración $s$ los dos supremos se acotan por
$$
                C(s^{2/3}m^{1/3}+m),\qquad
                C(s^{1/3}m^{2/3}+m),
$$
con fallo $\le C'e^{-dm}$. Esto usa que $\sup_{1\le l\le s}l^\alpha(m+\log(s/l))^\beta\le C_{\alpha,\beta}s^\alpha m^\beta$ para $\alpha,\beta>0$, y $\log s$ se absorbe en $s^{1/3}$. Sustituir da (954). Para una trayectoria de déficit $E$, el déficit en la nueva consulta es $\le E$ por sustitución del recorrido completo desde la entrada original hasta la llegada, usando que la altura al corte domina el valor alcanzado allí. Por (945) se obtiene la versión de (951).
