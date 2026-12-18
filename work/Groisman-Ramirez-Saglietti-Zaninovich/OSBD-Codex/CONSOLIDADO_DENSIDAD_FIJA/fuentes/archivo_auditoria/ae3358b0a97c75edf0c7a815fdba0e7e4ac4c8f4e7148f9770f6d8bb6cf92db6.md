# Dónde está el contacto

Fijemos los destinos $0,n$ con $n\ge1$ a tiempo cero y el desempate inferior. En el ambiente estacionario ordinario sin inserciones usamos (Datos-arista), (Área), (Mitad) y (Masas). Recordemos que $\lambda$ en este cálculo es la ley ordinaria por conteo en la fila $i$ y Lebesgue en el instante $u<0$. Escribimos
$$
 \begin{gathered}
     I=I_{0n},\qquad d\nu_n=I\,d\lambda/M_n,\qquad
     Z_*=\frac{B_{0n}}{2I}\quad\text{bajo }\nu_n,\\
     0\le Z_*\le 1,\qquad
     \mathbb E_{\nu_n}Z_*=\frac{j}{2M_n},\qquad j/2\le M_n\le C .
 \end{gathered}
 \tag{Sesgo}
$$
Así $\nu_n$ es una ley de ambiente con punto marcado. En todos los cambios de ley las constantes son locales en $r$.

## La separación ordinaria

El gradiente de equilibrio a un tiempo fijo es medible respecto de los relojes pasados. En efecto, dados los relojes de las últimas $t$ unidades, dos copias con entradas independientes $\mu_r$ al comienzo son independientes con la misma ley condicional que el proceso ordinario. Para el indicador de que un gradiente toma un valor dado, la esperanza de su varianza condicional es a lo sumo la probabilidad de discrepancia, que tiende a cero por (Olvido). El indicador es límite en segunda norma de funciones de los relojes anteriores. Usamos simultáneamente todas las filas, valores y tiempos racionales. La evolución en intervalos finitos desde esos cortes da una versión causal en todos los tiempos, con la altura común anclada cuando se calculan diferencias.

Consideremos las dos trayectorias elegidas hacia los destinos, leídas desde el pasado de equilibrio. Al extender el horizonte hacia atrás no cambian las porciones ya leídas desde los destinos, pues en cualquier corte interior se usan las alturas de equilibrio de ese corte y el mismo desempate inferior. Por (Orígenes), casi seguramente se encuentran a alguna antigüedad finita. Comparten todo el pasado hasta su separación y no se vuelven a tocar. Hacia adelante la separación es una única marca de la fila $b+1$ a tiempo $s<0$, donde la primera trayectoria queda en $b$ y la segunda avanza desde $b$ a $b+1$. Llamaremos $(b,s)$ a la separación, con $b$ la fila inferior.

## Forzar la separación con una lista ordenada

Sean $l\ge2$ entero y $0<\tau<1$. En el fondo con $I>0$, $m_i\le l$ y sin marcas en las cuatro filas $i-1,i,i+1,i+2$ durante $(u-\tau,u)$ agregamos la lista
$$
                   i,\quad i+1,\quad
                  \underbrace{i,\ldots,i}_{d_0}.
 \tag{Lista-separación}
$$
Los tiempos son los de puntos uniformes independientes en el intervalo, ordenados, sorteados de nuevo condicionalmente en el punto marcado, la lista de filas, el fondo y todos los datos auxiliares que se conserven. El corte en $u$ queda después de toda la lista. Las demás actualizaciones del intervalo conmutan con ella.

Veamos por qué la segunda letra es exactamente la separación. Ponemos $a=i+1$. El área positiva exige $X_0>0,\ d_n>d_0$. Por (Datos-arista), $1+b_i'>b_a'\ge1+b_a$ de modo que al sonar $a$ elige estrictamente como predecesora a $i$. La primera actualización de $i$ la deja estrictamente más alta que su vecina izquierda, de modo que las siguientes en $i$ eligen a $i$. Por tanto en el corte $u$ las dos alturas nuevas son $b_i'+d_0,\ 1+b_i'$.

Hacia cero, la opción por $i$ da $H_0+d_0$ en la notación de (Datos-arista), pues $b_i'+P_i^0=H_0>h_0^a$. Esto domina estrictamente a todas las otras filas salvo $a$, cuya opción $1+b_i'+P_a^0$ es a lo sumo $H_0+d_0$. El menor ganador es $i$ incluso con empate. Hacia $n$, la opción por $a$ da $H_n+d_n>H_n+d_0$, estrictamente mayor que cualquier otra. El desempate inferior elige la menor fila ganadora en el corte por el argumento de mínimo y máximo de caminos. Retrocediendo por las letras comprobamos así que $b=i$ y $s$ es el tiempo de la segunda.


## Transferencia

Sea $E$ un suceso marcado que en las condiciones anteriores implica, al agregar la lista, un suceso ordinario $A$ casi seguramente. El suceso $A$ ha de ser el mismo para todos los puntos marcados. Se permiten datos auxiliares independientes de los relojes y del sorteo de los tiempos de inserción, que se conservan en la operación. Entonces
$$
 \begin{aligned}
 \nu_n(E)\le C\big[&e^{-d l}+
         \exp\{C(\log(2+l))^{100}\}\sqrt\tau\\
       &+(1+l)^3((l+2)/\tau)^{l+2}\,\mathbb P(A)\big] .
 \end{aligned}
 \tag{Palabra}
$$
Si $E$ exige además $-u<t$, se puede multiplicar el último término por $\min(t,\tau)$. Aquí y en adelante $\mathbb P$ incluye los auxiliares cuando corresponda.

Por (Contacto) e $I\le m_i^2$ se paga la cola de $m_i$ con el primer sumando. En el resto, el contacto exige $J_i$ y déficit $D_i\le f_i\le l$ como al final de la prueba de (Contacto). El fallo del vacío tiene probabilidad condicional a lo sumo $\min(1,4\tau)$ dados la historia hasta $u-1$ y los relojes posteriores a $u$. Con $I\le l^2$, (Consulta) con $L=1$ y (Aristas) dan el segundo sumando.

Para cada largo $h=d_0+2\le l+2$ la densidad del ordenamiento temporal es $h!/\tau^h$. Aplicamos (Inserción) a listas de marcas distintas en la ley de Poisson. En la realización de llegada la suma es sobre las listas que se podrían borrar. Para cada $u$ y largo hay a lo sumo una, pues $i=b$ y deben borrarse todas las marcas de esas cuatro filas en el intervalo. Además $s<u<s+\tau$. La integral en $u$ aporta a lo sumo $\tau$, o $\min(t,\tau)$ en la versión restringida. Usamos $I/M_n\le C l^2$ y sumamos en los largos. Esto prueba (Palabra). Rigurosamente se trabaja en un horizonte $-N\le u<0$ anclando antes de $-N-1$. Se toma la misma entrada anterior, determinada por el pasado. Las relaciones casi seguras de la evolución en el ambiente de llegada se aplican por la identidad de inserción, primero en recintos finitos. Luego se agotan filas y horizontes por monotonía de integrales no negativas.

## Escala temporal y espacial

Para $n$ suficientemente grande definimos $T_n=t_r(\sqrt n)$ de modo que $R_{T_n}=n$. Para los $n$ menores se puede tomar $T_n=1$, de modo que $R_{T_n}\asymp n$ para todos. Una forma uniforme del control que usaremos es, para $L\ge2$,
$$
 \nu_n\{-u\notin[T_n/L,L T_n]\ \text{o}\ |i-cu|>Ln\}
                         \le C e^{-d\sqrt{\log L}}.
 \tag{Zona}
$$

En la realización ordinaria, la posibilidad de separación demasiado antigua, $-s>LT_n$, tiene probabilidad $\le C L^{-2\theta}$ por (Orígenes) y (Reloj). Si $-u\le L T_n$, la antigüedad de la segunda letra es a lo sumo $L T_n+1$. En el horizonte $2L T_n$ el confinamiento del elegido hacia cero por (Tránsito-propio) y $R_{2L T_n}\le C n L^{2\Theta}$ dan una probabilidad $\le C_p L^{-p}$ para $|b-cs|>Ln/2$ en ese rango de antigüedades, por $2\Theta<1$. Se usa $|s-u|\le1$ y se aumentan las constantes para $L$ acotado.

Si $t=T_n/L\ge1$ y $-u<t$, entonces $-s<2t$ y a antigüedad $2t$ los dos destinos tienen el mismo origen. Como $R_{2t}\le C n L^{-2\theta}$, el confinamiento de ambos da de nuevo cualquier potencia inversa de $L$. Para $t<1$ se tiene $-s<t+\tau$. Un origen común a antigüedad $t+\tau$ obliga a un alcance de al menos $n$ hacia atrás desde el segundo destino, pues el origen no puede estar a la derecha de cero. Por el cono de Poisson la probabilidad es $\le(t+\tau)/n$. Al aplicar (Palabra) usamos la longitud adicional de integración, lo que da antes del costo de densidad
$$
       \frac{(t+\tau)\min(t,\tau)}n
            \le \frac{2t}n\le C L^{-2\theta},
$$
por $n\ge d T_n^{2\theta}$ y $T_n<L$.

Por último elegimos $l=\lceil a\sqrt{\log L}\rceil$ y $\tau=e^{-l}$ con $a$ suficientemente pequeño, para $L$ grande. El segundo error de (Palabra) es $\le C e^{-l/4}$ porque $(\log(2+l))^{100}=o(l)$, y el logaritmo del factor de densidad es $l^2+O(l\log(2+l))$. Esto da (Zona). En particular $L=n^\epsilon$ para cualquier $\epsilon>0$ fijo da un fallo menor que toda potencia inversa de $\log n$.

