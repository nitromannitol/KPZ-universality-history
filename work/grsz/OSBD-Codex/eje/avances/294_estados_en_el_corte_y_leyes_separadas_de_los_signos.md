# Estados en el corte y leyes separadas de los signos

**14 de diciembre de 2026. Objetivo A.** Desintegramos la ley de [293] por los valores de las dos colas antes de la caída elegida. Se obtiene un peso binomial negativo en cada estado. El signo positivo queda en el vértice del cuadrante y el negativo sobre los dos ejes, incluido el vértice. En particular el signo positivo se estudia con dos cadenas que comienzan en un estado fijo, incluso al aproximarnos a la tasa crítica.

## 1. Distribución de los estados

En $\mathcal Q_\mu$ de [293] ponemos
$$
        q=1/\mu,\qquad \xi=1-q,\qquad
          a=X(0-),\qquad b=Y(0-).
$$
Los parámetros $a,b$ no incluyen la caída de $R$ en cero. La cola $X$ se calcula con los saltos de $L$ a tiempos positivos y $N'_1$ en ese lado. Análogamente $Y$ con las caídas de $R$ anteriores a cero y $N'_2$ en el pasado. Por tanto son independientes. Se cumple
$$
    \boxed{\displaystyle \Pr(a=n)=\Pr(b=n)=\xi^2(n+1)q^n
                                     \qquad(n\ge0).}               \tag{1}
$$

Más generalmente, en un semieje con par ordenado $P,Q$ de tasa $\mu$, empezando con brecha estricta entera $d\ge1$, la densidad hasta $t$ es $(d+P(t)-Q(t))/d$ sobre la supervivencia estricta de esa brecha y cero fuera. Sea $N'$ un reloj independiente de tasa uno. Para todo entero $e\ge1$,
$$
    \Pr\{\sup_{t\ge0}(N'(t)-Q(t))<e\}
        =\frac{F_q(d,e)}d,\qquad
        F_q(d,e)=d-(d+e)q^e+e q^{d+e}.                            \tag{2}
$$
En efecto, en las tres letras sin condicionar las brechas $d+P-Q,e+Q-N'$ tienen saltos $(1,0),(-1,1),(0,-1)$ con tasas $\mu,\mu,1$. La función $F_q$ se anula en los ejes y es armónica para esas tasas en el interior. Se verifica sobre los tres términos por $\mu q=1$. Además $0\le F_q\le d$ pues $e q^e(1-q^d)\le d(1-q^e)$, usando $e q^e(1-q)\le1-q^e$. La martingala detenida se integra a tiempo fijo, justificado por la primera norma del número de saltos hasta allí. Cambiando la ley de $P,Q$ se obtiene $F_q(d,e)/d$ como la media del cociente de $F_q$ por la primera brecha a ese tiempo, con indicador de que la segunda siguió positiva. Bajo la ley transformada $Q(t)/t\to\mu$ casi seguramente por concentración exponencial frente al peso afín en tiempos enteros y monotonía. Por tanto la segunda brecha crece linealmente al infinito en la supervivencia. El cociente tiende a uno allí, uniformemente en la primera brecha entera positiva, pues el error es a lo sumo $(1+e_t)q^{e_t}$ si $e_t$ es la segunda brecha. Dominación prueba (2). Dar a $F_q(d,0)$ el valor cero y tomar diferencias a $d=1$ da (1).

## 2. Ley en cada semieje dado el estado inicial

Usamos coordenadas de tiempo hacia afuera en cada mitad. Las letras $P,Q$ son las de [293, §1] para las salidas $L,R$. Hacia el futuro $Q$ cuenta las subidas de $L$, y hacia el pasado, las caídas de $R$. Llamamos etiquetas de $Q$ a los saltos que cobraron en su fila y análogamente para $P$. Damos una generación por cuatro relojes para cada mitad, condicional en $(a,b)$. Escribimos
$$
    H_q(i,j)=\sum_{l=1}^{j+1}\sum_{v=0}^{l-1}q^v
                         +i\sum_{v=0}^{j} q^v,\qquad i,j\ge0        \tag{3}
$$
y cero si $j=-1$. En este capítulo $H_q$ tiene dos argumentos. A $q=1$ es $(j+1)(1+i+j/2)$.

Partimos de un estado $(i_0,0)$ y tres relojes ordinarios $P,E,N$ de tasas $\mu,\mu,1$. Se calcula $(i,j)$ así.

- En $P$ aumenta $j$ en uno.
- En $N$ aumenta $i$ y disminuye $j$ en uno. Es un salto de $Q$ con etiqueta.
- En $E$ con $i>0$ disminuye $i$ en uno. En $E$ con $i=0$ disminuye $j$ en uno. Sólo en este último caso es un salto de $Q$ y no tiene etiqueta.

Se mata al llegar a $j=-1$. La ley requerida usa la densidad a tiempo $t$
$$
           {\bf1}_{\rm vivo}\, H_q(i(t),j(t))/H_q(i_0,0).           \tag{4}
$$
El cuarto reloj es de tasa uno e independiente. Sus marcas aumentan una cola $y$ en uno, y en cada $P$ la cola disminuye en uno si es positiva, dando etiqueta a $P$ exactamente en esas disminuciones. En el pasado y futuro usamos respectivamente
$$
         (i_0,y_0)^-=(b,a),\qquad (i_0,y_0)^+=(a,(b-1)^+).
$$
La caída central tiene etiqueta 2 si y sólo si $b>0$. Las dos realizaciones son independientes condicionalmente en $a,b$. En términos del déficit de [293, (2)], $J=j$ en el pasado y $J=1+j$ en el futuro, respetando la inversión de los lados en el pasado.

**Justificación de (4).** Empecemos con brecha $d=j_0+1$ y la construcción no causal del §1, donde la cola asociada a $Q$ a tiempo $t$ se calcula con los incrementos estrictamente posteriores de $N'$ y $Q$. Bajo la ley con brecha, dado el prefijo de los tres relojes $P,Q,N'$ y su brecha final $d'$, esa cola tiene en $n$ masa
$$
  \frac{F_q(d',n+1)-F_q(d',n)}{d'}
     =\frac{\pi_n\,\xi H_q(n,d'-1)}{d'},\qquad \pi_n=\xi q^n .     \tag{5}
$$
Es la propiedad de Markov de la brecha y (2). La identidad resulta de sumar dos series geométricas en (3). Bajo la ley sin orden tiene masa $\pi_n$ e independencia del prefijo. Por tanto en el prefijo junto con la cola al final la densidad es
$$
          {\bf1}_{\rm vivo}\,\xi H_q(i(t),j(t))/(j_0+1) .
$$
Esos datos reconstruyen la cola hacia atrás en todo el intervalo y las etiquetas de $Q$. En la base sin orden, por la inversión de [293, §2], equivalen a una cola inicial de ley $\pi$ y tres relojes ordinarios $P,E,N$ hacia afuera con las reglas descritas. En particular la supervivencia es $j\ge0$ en esa lectura. Dividiendo por el cambio de peso inicial $\xi H_q(i_0,j_0)/(j_0+1)$ obtenemos (4), también con $j_0$ arbitrario si adaptamos el denominador. El otro auxiliar es independiente antes de generar la cola $y$. Esta argumentación prueba consistencia de (4) para todo $q\in[1/2,1)$ y su extensión a $q=1$ se hace por continuidad de la identidad armónica de un paso, o por [96, §1]. En los relojes de tiempo continuo el ritmo superpuesto de las tres letras sigue siendo $2\mu+1$ por esa identidad.

## 3. Soporte, cotas y representación exacta

Escribimos $\mathbb E^q_{a,b}$ en la realización de §2 y $z^\pm_{a,b}(q)=\mathbb E^q_{a,b}(Z')^\pm$ por (2) de [293]. También admitimos $q=1$ para estos valores condicionales. Aun en ese caso definimos las pérdidas por los ínfimos, enteros no negativos con competidor finito en cero como se verifica a continuación.

En ambas mitades con $j_0=0$ el número de saltos $P$ que se pasan hasta una primera etiqueta de $P$ tiene cola exponencial uniforme en los enteros $a,b\ge0$ y en $q\in[1/2,1]$. En efecto la densidad (4) es a lo sumo $C(1+m)^2$ a $m$ letras pues $i\le i_0+m,j\le m$ y $H_q(i_0,0)=1+i_0$. En una longitud $u$ basta que haya un nacimiento del cuarto reloj en la primera mitad y algún salto $P$ en la segunda. La excepción tiene probabilidad $\le C e^{-c u}$ por ese peso y las colas de Poisson. La cantidad de letras hasta $u$ tiene colas exponenciales por encima de $C_1u$ con $C_1$ grande. Las etiquetas $Q$ se encuentran también en tiempo finito por el mismo argumento con la letra $N$. Se justifican así los conteos de $l,r$ en cada compacto y
$$
       \sup_{a,b\ge0,\ 1/2\le q\le1}
             \mathbb E^q_{a,b}\exp(c_1 d'_{12})<\infty             \tag{6}
$$
para algún $c_1>0$, tomando $0-$ y sumando a lo sumo uno por la caída central.

Si $a>0$, el primer $P$ en el pasado lleva etiqueta 1, luego $l(0-)=0$. Si $b>0$, la caída de cero lleva etiqueta 2, luego $r(0-)=0$. Cuando ambas cosas ocurren $d'_{12}=0$. Cuando al menos una ocurre, una pérdida individual se anula y $Z'\le0$ por monotonía de las pérdidas. En particular el signo positivo exige $a=b=0$.

Para $q=(1+\ell^{-1/2})^{-1}$ y $j^\pm$ definidos como en [160] con la parte indicada del funcional, se tiene
$$
 \boxed{\begin{aligned}
     j^+(\ell)&=q^4 z^+_{0,0}(q)+O(\ell^{-4}),\\
     j^-(\ell)&=q^4\left[z^-_{0,0}(q)+
       \sum_{m\ge1}(m+1)q^m
                \{z^-_{m,0}(q)+z^-_{0,m}(q)\}\right]+O(\ell^{-4}).
 \end{aligned}}                                                     \tag{7}
$$
Es (1) y [293, (4)] pues $\ell^2\xi^4=q^4$. La serie converge para cada $q<1$ por (6). Para la primera línea hay una sola ley que estudiar. La cota (6) no autoriza el desarrollo término a término de la segunda al tender $q$ a uno.

## 4. Reglas para el cálculo por mitades

En cada mitad sean $U^\pm$ la menor $j$ justo después de una etiqueta de $Q$ en la orientación hacia afuera, $V^\pm$ la menor $j$ justo antes de una etiqueta de $P$, $W^\pm$ la cantidad de saltos $P$ previos a la primera etiqueta de $P$. Finalmente sea $D^\pm$ el mínimo, sobre una etiqueta $Q$ seguida más tarde por una etiqueta $P$ en esa mitad, de $j$ inmediatamente después del salto de $Q$ más el número de saltos $P$ estrictamente intermedios. Los superíndices se refieren al semieje. Entonces
$$
 \begin{aligned}
     d'_1&=\min\{V^-,1+U^+\},\\
     d'_2&=\min\{U^-,1+V^+,\,e_b\},\\
     d'_{12}&=\min\{D^-,1+D^+,\,W^-+w_b\},\\
   (e_b,w_b)&=
       \begin{cases}(0,0)& b>0,\\
                (+\infty,1+W^+)& b=0 .
       \end{cases}
 \end{aligned}                                                      \tag{8}
$$
Para una sola obligación izquierda se toma el máximo de $L+R$ justo después de una etiqueta 1, pues hasta la siguiente el prefijo obligado queda constante y el sufijo libre no crece. Para la derecha se usa el instante justo antes de una etiqueta 2. Al exigir ambas, para una etiqueta 1 anterior a una etiqueta 2, el déficit es el posterior a la primera más el número de caídas de $R$ estrictamente intermedias. También es el anterior a la segunda más el número de saltos de $L$ estrictamente intermedios. La optimización de las dos listas puede hacerse sobre esos pares, por la constancia de ambos valores obligados hasta el siguiente cambio en sus respectivas orientaciones. En el pasado se toma la segunda expresión para leer las letras hacia afuera. Para un par que cruza el corte $0-$ basta el último salto etiquetado antes y la primera caída etiquetada después. Esto da (8), incluida la eventual caída de cero. El argumento usa sólo las reglas de los conteos y vale en la ley crítica condicional. $\square$
