# Revisión adversarial de [175] · Barrera logarítmica

**13 de diciembre de 2026. Dictamen favorable.** Revisé [175](175_barrera_logaritmica_casi_segura.md), versión 79050ec1445e, con las entradas [170]–[174]. Los dos enunciados se siguen con el origen común, las unidades de [170, §1] y la malla $k^{-1}\mathbb Z^4$ de [172, §1]. Conviene explicitar cómo se aplica el módulo de [172] en muestras cortas y si $N$ se toma entero. Ambas precisiones se resuelven dentro de la prueba.

## 1. Una copia de cada vector

En [175, §2] se tiene uniformemente $L_i\le K/2$ para $N$ grande, pues $K^{-1/3}\Lambda\to0$. Así $K\le k\le4K$ y $\theta_{ik}=n_i/k\in[\ell/4,2\ell]$. Además
$$
       |\theta_{ik}-n_i/j_i|\le 2N L_i/K^2
                  \le 2C_2\ell K^{-1/3}\Lambda .
$$
El margen de (2) absorbe esta pérdida en los dos índices incluso para $c_0$ pequeño fijo. Para $q=\lceil M_1K/\Lambda^5\rceil$ se cumple $q/\Lambda\to\infty$ y $q/K\to0$ con cualquier $M_1$ fijo. Si $r>q$,
$$
   \frac{r K^{-1/3}\Lambda^2}{\Lambda^{1/3}r^{2/3}}
              =\left(\frac{r\Lambda^5}{K}\right)^{1/3}>M_1^{1/3},
   \qquad \Lambda\le\Lambda^{1/3}r^{2/3}.
$$
Basta $M_1>(8M/c_0)^3$ para que los tubos de muestras distintas no se toquen en ninguna fila común.

En cada muestra la unión de los tubos truncados es determinista. Se pega la restricción del original allí y la de una sola familia privada en el complemento. El sistema pegado es Poisson de tasa uno con filas independientes, por lo que la muestra tiene la ley conjunta requerida por [174, §1], incluso si los tubos se superponen dentro de ella. Las distintas muestras son independientes por disjunción de las regiones originales y por la independencia de los privados. Estas afirmaciones de ley preceden al evento de comparación.

Es posible fijar primero los grados y exponentes de [167, §1] y [168, §3] pues $\ell\ge N^{1-b}$. Se pueden tomar pendientes de comparación entre $\ell/8$ y $4\ell$ y exponente de fallo $A_*$ con $(1-b)A_*>A+4$, cubriendo el original y los $\le N^2$ sistemas pegados. Sus leyes marginales dan las mismas constantes para cualquier elección determinista de tubos. Esto permite fijar $M$ para la localización y luego $M_1$.

Por [168, (4)] con déficit cero, los cortes tras $r-1,r$ filas de un óptimo en cada sistema encierran sus marcas de la fila $r$, con costo adicional $\le2\ell$ al referir ambos cortes a $r\theta_{ik}$. Se incluye $r=1$ usando el tiempo cero. En el corte $u_q$ tras $q$ filas,
$$
      |u_q/q-\theta_{ik}|
             \le C_A\ell\big((\Lambda/q)^{1/3}+\Lambda/q\big)=o(\ell).
$$
Se conserva el sufijo del óptimo fuente y se completa en el destino hasta ese corte. Las marcas del sufijo pertenecen a ambos sistemas, y los cortes cerrados admiten la concatenación al no haber empates entre filas distintas del destino. [167, (1)] se aplica a los dos prefijos a las mismas puntas, con idéntico centro $qg(u_q/q)$ y sin condicionar en el corte. Al invertir el sentido se obtiene el control absoluto. En unidades $\sqrt{\theta_{ik}}\,k^{1/3}$ el precio es $O_A(\Lambda^{2/3}(q/K)^{1/3})=O_A(\Lambda^{-1})$, incluido el techo. No hace falta comparar por separado la franja de [174] con el prefijo sustituido.

## 2. Probabilidad de una desviación y retiro de auxiliares

Para $0<a'<a<b<b'<1$ se tiene $n_i^{a'}\le j_i\le n_i^{b'}$ eventualmente y $L_i\le j_i$. En [174, (1)] se usa $T=n_i$, $D_i\le C_2\Lambda$. Su convención en inviabilidad da $f(-\infty)=-1$. Reemplazar el valor normalizado por cero como en [170, §1] sólo aumenta esta prueba. Basta el signo $\ge$ de [174], pudiendo reducir $c$ si se quiere desigualdad estricta.

Para $N$ grande se tiene $1+C_2\Lambda\le (1+2C_2)\log N$. Se puede elegir $0<\epsilon<\epsilon_0$ con
$$
       (1+2C_2)\epsilon<\min(c,\delta/(4C)).
$$
La condición de [174] queda satisfecha y cada probabilidad de éxito es al menos $c\epsilon N^{-\delta/4}\ge N^{-\delta/2}$ eventualmente. Tanto $\epsilon$ como el margen $c\epsilon$ son independientes del exponente $A$ de fallo y de la lista geométrica. Por independencia incondicional la probabilidad de que fallen todas es $\le\exp(-N^{\delta/2})$. Se descarta después la excepción de comparación y transferencia, de orden $O_A(N^{-A})$.

Para formular el evento en los originales basta exigir que alguna media canónica alcance $\pi f+3c\epsilon/4$ y que se cumplan las comparaciones uniformes de §3 con error $\le c\epsilon/4$. Su preimagen en la extensión contiene el acierto anterior para $N$ grande por el costo $O_A(\Lambda^{-1})$ y la constante de Lipschitz uno. Se puede elegir el primer índice que alcanza ese umbral usando sólo los originales. Así se obtiene un único testigo para las dos opciones y para todos los datos externos, con $\eta=c\epsilon/2$. La cota de fallo de §2 es uniforme para cada lista determinista. Una unión simultánea sobre todas las listas de tamaño creciente no está justificada ni se usa.

## 3. De la altura a la evaluación del campo

En $z_k$ de [175, §3], con unidades nominales en [59, (1)], las columnas son exactamente $0,\ldots,k-1$ y la última punta física es $n(1-1/k)+(n/k)=n$. Para $\lambda=n/k$ el centro es
$$
        (k-1)g(\lambda)+b_\lambda\lambda
                       =kg(\lambda)-c_\lambda .
$$
Por tanto se suma $c_\lambda/s_k(\lambda)=O(k^{-1/3})$ a la altura normalizada de [175], usando [57, (2)]. Se elige aquí el perfil y las perturbaciones de esa altura. La transferencia posterior al campo canónico y desde él a la evaluación final permite otros perfiles, perturbaciones y unidades en el campo final.

**Alcance de [172, (4)].** Las muestras de [175] pueden tener $Q_f<1$. Para usar literalmente las convenciones de probabilidad de [172, (2)] basta pedir su módulo con $K'=j_i$ en el intervalo auxiliar completo $[j_i,2j_i]\cap\mathbb Z$. Contiene la muestra y su $Q_f$ es al menos $j_i^{1/3}/\log^{10/3}(2+n_i)\to\infty$. También se puede usar directamente la prueba de [172, §2], que estima cada campo canónico sin condición sobre la longitud. Para $B=2$ los puntos $z_k,z$ están en el compacto y los términos de (4) suman $O_A(\Lambda K^{-1/3})$. El punto $z$ es un vértice, así que interpolar conserva el valor. Sumando [170, (4)] para la altura y para los dos pasos de campo se obtiene error total
$$
      O_A\big(\Lambda K^{-1/3}+\sqrt{\Lambda}\,\ell^{-1/4}\big)=o(1).
$$
Los fallos para los distintos tiempos se unen con exponente aumentado. En el acierto todos los valores usados son finitos.

## 4. Selección de ventanas y de tiempos

A $N=n$ fijo, la progresión de inicios de [175, §4] tiene al menos $(K-L+1)/\lceil K^{2/3}\Lambda^2\rceil\ge cK^{1/3}/\Lambda^2\ge N^{a/4}$ términos para $N$ grande. El paso excede $L$ y la última ventana termina a más tardar en $2K$. La diferencia mínima de pendientes es al menos $N K^{2/3}\Lambda^2/(4K^2)$, suficiente con $c_0=1/4$. Se usa $\delta=a/4$ en §2 y se suman los fallos para $O(n^2)$ pares $(K,L)$ con $A>3$. Borel–Cantelli da simultaneidad eventual en todos los pares.

Para los tiempos con $K=\lfloor N^\alpha\rfloor$ y $a<\alpha<b$, la progresión tiene al menos $cK^{1/3}/\Lambda^2\ge N^{a/4}$ términos. Se tiene $K\le j_i\le3K$ y sirve $C_2=2\cdot3^{2/3}C_0$. La diferencia entre potencias $n_i^{1-\alpha}$ es al menos $(1-\alpha)(2N)^{-\alpha}N K^{-1/3}\Lambda^2$, comparable por abajo con la escala de (2). El error de los dos pisos dividido por esa escala es $O_\alpha(N^{-2\alpha/3}/\Lambda^2)=o(1)$. La lista se fija antes de mirar los relojes gracias a la hipótesis sobre $L_n$. Basta sumar en enteros $N$ con $A>1$. Si se pretende todo $N$ real grande, para cada entero $m$ basta usar la misma progresión empezando en $m+1$ hasta $2m$, con parámetros de $m$. Las estimaciones siguen vigentes y $[m+1,2m]\subset[N,2N]$ para $m=\lfloor N\rfloor$.

Finalmente $g\mapsto\tanh(g(0,0;0,1))$ es una prueba continua acotada en la topología de [172, §1], con esperanza límite $\pi f$. Las desviaciones a tiempos arbitrariamente grandes impiden la convergencia débil casi segura correspondiente en ambas marginales. La conclusión en probabilidad para $L_n/j_n^{2/3}\to\infty$ usa precisamente los datos geométricos deterministas de [173, §1], con selecciones medibles de los perfiles y perturbaciones. El evento casi seguro de la segunda afirmación puede depender de la sucesión de longitudes, como se indica.
