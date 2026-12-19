# De la inserción al perfil ordinario

Las alturas terminales $h=(h_a)$ se leen en una lista finita de filas distintas a tiempo cero. Para el contacto de dos destinos $a<b$ usamos (Datos-arista), (Área) y
$$
 \begin{aligned}
 \int D\,d\lambda &=\int_{-\infty}^0\mathbb E\sum_i D(u,i)\,du,\qquad
 d_{ab}=(d_b-d_a)^+,\\
 D_{ab}&=\sum_{z=0}^{d_{ab}-1}\min(X_a,X_b+z),\\
 B_{ab}&=\min(d_{ab},(X_a-X_b)^+),\\
 M_{b-a}&=\int I_{ab}\,d\lambda .
 \end{aligned}
$$
La suma vacía vale cero. Aquí $M_n$ nombra la masa media de contacto a distancia $n$, independiente de $a$ por traslación. De (Contacto), $M_n\le C$ y se permiten también factores polinómicos en $m_i+K_i$. El fondo en $\lambda$ es el ambiente **sin** las dos inserciones. Usamos $I_{ak}^{\circ}=I_{\min(a,k),\max(a,k)}$ para $a\ne k$. La integralidad da
$$
                        I_{ab}=D_{ab}+B_{ab}/2 .
 \tag{Mitad}
$$
En efecto la función integrada es afín en cada intervalo unitario y el error de la suma izquierda es la mitad del incremento total.

## Retirada sin una tasa de mezcla

Para $\phi$ acotada e invariante por sumar una constante a todas las alturas, los valores medios de (Potenciales) en $-T$ satisfacen, con los destinos fijos,
$$
      K_{\mathcal P_a}(-T)\longrightarrow j\,\mathbb E\phi(h),\qquad
      K_{\mathcal P_{b\setminus a}}(-T)\longrightarrow0 .
 \tag{Retirada}
$$
Basta que las evaluaciones de la función sean medibles. En efecto, si la respuesta de una marca es igual en todos los destinos, el test no cambia al recorrer la capa. Si es distinta, alguna diferencia respecto de la coordenada $a$ tiene módulo al menos uno. Truncando las amplitudes de los conos en $C_0\log(2+T)$, el error al sustituir la primera expresión por $\mathbb E[L_a\phi(h)]$ es en esa parte a lo sumo
$$
 C\|\phi\|_\infty\log(2+T)
                 \sum_k \mathbb E\sum_i|A_i^a-A_i^k| = o(1)
$$
por (Respuesta). Aquí $L_a=\sum_i A_i^a$. En el resto se usa la segunda norma de (Masa-cruda) y probabilidad menor que cualquier potencia inversa prefijada por los conos y (Gradiente). Para el segundo potencial la longitud total se paga directamente por la suma de diferencias de respuestas entre $a,b$.


Para $\epsilon>0$ pequeño fijo en $-T$ tomemos entradas de $\mu_{r\pm\epsilon}$ en acoplamiento ordenado, independientes en conjunto de la entrada original y de los relojes posteriores. Se propagan por esos mismos relojes. En el intervalo finito de gradientes que determina las alturas relativas, en el tiempo cero el perfil original queda entre los de comparación en orden de gradientes, salvo probabilidad $\le C_\epsilon e^{-d_\epsilon T^{1/3}}$ a $T$ grande. En efecto las tres velocidades están estrictamente separadas a $\epsilon$ fijo. Aplicamos (Origen) con tolerancia menor que un quinto del hueco mínimo entre velocidades. Para la cota superior el óptimo del precio mayor hacia la fila $x$ parte a la izquierda del óptimo original hacia $x-1$. Al intercambiar después del cruce se obtiene
$$
             h_x^+ +h_{x-1}\le h_{x-1}^+ +h_x .
$$
Para la inferior se intercambian los papeles con el precio menor. La probabilidad de fallo aún es despreciable con peso $L_a$ por (Masa-cruda).

Los comparadores discrepan en ese intervalo con probabilidad $O(\epsilon)$ por orden, integralidad y medias, con constante según la lista. Con peso $L_a$ este costo se multiplica exactamente por $j$. En efecto dados los relojes de la losa y las dos entradas de comparación, la media de $L_a$ es $j$ por (Masa). También la esperanza del test del comparador inferior con peso $L_a$ es exactamente $j$ veces su esperanza ordinaria. Sustituir en las dos medias el perfil original por ese comparador cuesta así $O(\epsilon)+o_T(1)$ para $\phi$ fija, lo que prueba (Retirada) enviando primero $T$ a infinito y luego $\epsilon$ a cero. En particular basta separar a precios fijos. No hace falta una estimación de la pendiente a la escala del corte.

## Flujo de todas las coordenadas

Sea $e_a$ el vector unitario en la coordenada $a$. Para una función $\phi$ invariante por constantes, de clase $C^2$ con primeras y segundas derivadas acotadas, se cumple
$$
 \begin{aligned}
 &\mathbb E\int_0^{f_a}\phi(h+w e_a)\,dw-j\mathbb E\phi(h)\\
 &\qquad=\sum_{k\ne a}\operatorname{sgn}(a-k)
                      \int I_{ak}^\circ\,\partial_k\phi(h)\,d\lambda+\mathcal E,
       \qquad
 |\mathcal E|\le C\sum_{k\ne a}\sum_l\|\partial_{kl}\phi\|_\infty .
 \end{aligned}
 \tag{Flujo}
$$
El valor absoluto de la izquierda para toda función invariante con costos Lipschitz por coordenada $L_k$ es $\le C\sum_{k\ne a} L_k$. Las constantes no dependen del número de filas.


Para comprobarlo, con $\phi$ inicialmente acotada, movemos $\mathcal P_a$ por (Rutas). En cero sólo se puede cobrar insertando en la propia fila y el límite anterior da la integral de la izquierda. En el pasado vale (Retirada). Dados $a<k$, la condición $d_a>d_k$ fuerza $X_k=0$. En efecto, con $X_k>0$ y $d_a>0$ hay accesos cruzados, de $i+1$ a $a$ y de $i$ a $k$. Por cruce y (Datos-arista), usando $L_a,R_a,L_k,R_k$ de esa fórmula,
$$
          d_a\le(R_a-L_a)^+\le(R_k-L_k)^+=d_k,
$$
una contradicción. Así en las alturas intermedias de (Rutas) la coordenada $k$ del recorrido partido menos la del recorrido único tiene signo débil $\operatorname{sgn}(a-k)$ y módulo de integral $I_{ak}^\circ$ por la cuenta de (Área). Para $k<a$ se usa la misma propiedad con los papeles invertidos. La propia coordenada coincide.

Esto prueba la cota Lipschitz por suma e integración, y permite aplicar (Rutas) a $\phi$ Lipschitz acotada hasta el pasado infinito. Para el desarrollo de primer orden integramos el gradiente de $\phi$ sobre el segmento entre los dos valores comparados. Cada punto de dicho segmento está a distancia en supremo $\le m_i$ de $h$. Sustituir cada $\partial_k\phi$ por su valor en $h$ cuesta en la arista a lo sumo
$$
                 m_i\sum_{k\ne a}I_{ak}^\circ
                                     \sum_l\|\partial_{kl}\phi\|_\infty.
$$
Se integra por (Contacto) con constante común por par. Para funciones no acotadas de la clase enunciada truncamos mediante $\phi_M=M\kappa(\phi/M)$ con $\kappa$ suave acotada, idéntica cerca de cero, $|\kappa'|\le1$. El nuevo término en la segunda derivada cuesta $O(\|\partial_k\phi\|_\infty\|\partial_l\phi\|_\infty/M)$. Se pasa al límite en la lista fija por (Contacto) e integrabilidad de los términos terminales por (Gradiente). Para la cota Lipschitz basta cortar los valores a $[-M,M]$.

## Una unidad en el contacto

Para toda función invariante con costos Lipschitz $L_k$,
$$
       \left|\int B_{ab}\phi(h)\,d\lambda-j\mathbb E\phi(h)\right|
                      \le C\sum_k L_k.
 \tag{Unidad}
$$


Tomamos primero $\phi$ acotada. Movemos $\mathcal P_{b\setminus a}$ desde el pasado, donde se anula por (Retirada). En cero se obtiene la misma integral que para $\mathcal P_b$ porque $a\ne b$. En el recorrido a altura $H_b+z$ de la coordenada $b$, $-X_b<z<d_b$, la condición de que $a$ esté quieta es
$$
 \begin{cases}
 X_a\le -z,&z<0,\\
 d_a\le d_b-z,&z>0
 \end{cases}
 \qquad\text{en el partido},\qquad
 X_a+d_a\le d_b-z\quad\text{en el único}.
$$
La resta de las longitudes vale
$$
     (X_b-X_a)^++(d_b-d_a)^+-(X_b-X_a+d_b-d_a)^+=B_{ab}.
$$
En efecto si $d_b<d_a$ se tiene $X_b=0$ y en el resto la cuenta es la de un mínimo. Además los indicadores coinciden salvo en el evento $X_a>0,d_b>d_a$, y la longitud total de discrepancia es a lo sumo $2m_i$ en ese evento. Estas diferencias pueden tener ambos signos.

Donde los dos indicadores valen uno se paga a lo sumo $\sum_{k\ne b} L_k I_{bk}^{\circ}$ por la variación de la función integrada en $z$. Donde difieren sustituimos por $\phi(h)$ a costo $\le2 m_i^2\mathbf1_{\{X_a>0,\ d_b>d_a\}}\sum_k L_k$. Las cotas son integrables por (Contacto). Así el valor terminal dista de $\int B_{ab}\phi(h)\,d\lambda$ en a lo sumo $C\sum_k L_k$. La cota Lipschitz de (Flujo) con $b$ en lugar de $a$ concluye la prueba. Aplicando a $|\phi|\wedge M$ y luego retirando el corte se obtiene integrabilidad ponderada para el caso no acotado y se extiende la fórmula por dominación.

Tomando la constante uno en (Unidad) y usando (Mitad),
$$
    \int B_{ab}\,d\lambda=j,\qquad
    j/2\le M_{b-a}\le C,\qquad
    \int D_{ab}\,d\lambda=M_{b-a}-j/2 .
 \tag{Masas}
$$
En particular, con $M=\mathbb E f_0^2$, la aplicación de (Flujo) a $\phi(h)=h_a-h_b-r(b-a)$, para la que se anula el resto, da
$$
            \operatorname{Cov}(f_0,S_n)+M/2=M_n,\qquad n=b-a.
 \tag{Mixta}
$$
El signo de la contribución de $\partial_b\phi=-1$ es positivo por $a<b$.


## Regreso a la ley ordinaria para otros pesos

En $C_{\rm loc}(\mathbb R)$ usaremos la distancia $\sum_{m\ge1}2^{-m}\min(1,\|g-g'\|_{[-m,m]})$ con normas del supremo. Para $0\le F\le1$ Lipschitz, $n\ge1$, $l\ge2$ entero, y para toda pareja $a<b$,
$$
 \int I_{ab} F(B_n^r)\,d\lambda
 \le C l^3\big(\mathbb E F(B_n^r)+4l n^{-1/2}\operatorname{Lip}(F)\big)
                    +C e^{-dl}.
 \tag{Perfil-directo}
$$
También se puede partir el dominio de $(i,u)$ en celdas medibles deterministas $Q$ en cantidad numerable. Si para cada una hay un suceso $E_Q$ medible respecto de la restricción de los relojes al exterior de una región medible determinista que contiene, para cada $(i,u)\in Q$, las filas a distancia $\le l+2$ de $i$ en $[u-1,u]$, entonces
$$
 \int I_{ab}\mathbf1_{E_{Q(i,u)}}\,d\lambda
       \le C l^3 \mathbb P\big(\bigcup_Q E_Q\big)+C e^{-dl}.
 \tag{Exterior-directo}
$$

En efecto, a horizonte finito integramos en $m_i+K_i\le l$, pagando la cola por (Contacto). Repetimos el cambio de variables de (Niveles-peso), ahora con un peso funcional o un suceso. Se ancla el proceso antes del comienzo de la primera unidad afectada. La contracción de la lista de antecesoras conserva todas las alturas terminales y las dos inserciones las modifican en a lo sumo $2l$ cada una. Tras reanclar en la fila cero e interpolar, el cambio del perfil en la distancia elegida es a lo sumo $4l/\sqrt n$. El suceso de la celda queda intacto porque todas las operaciones ocurren en la región indicada.

Así en la realización de llegada se puede usar para todos los niveles cobrados el mismo mayorante, dado por $F$ del nuevo perfil más $4l\operatorname{Lip}(F)/\sqrt n$, o por la indicadora de la unión. Esto se hace conservando aún el corte de la realización de partida. La misma cuenta por pares y niveles da el factor $\mathrm e\,l(l+1)(2l+1)$ contra la media ordinaria del mayorante. Quitamos el horizonte por monotonía. Ninguno de estos pasos supone la independencia del perfil y del contacto.

