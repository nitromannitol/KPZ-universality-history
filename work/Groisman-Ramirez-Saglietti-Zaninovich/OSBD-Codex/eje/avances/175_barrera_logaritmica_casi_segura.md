# Una barrera logarítmica para la convergencia casi segura

**13 de diciembre de 2026.** Pasamos de la desviación de una muestra de [174] a un enunciado casi seguro sobre una familia de relojes. Se mantiene fijo el origen. Usamos ventanas disjuntas dentro de un horizonte, y también una ventana determinista por horizonte a lo largo de todos los tiempos enteros.

## 1. Dos consecuencias

Empleamos una única realización de los procesos de Poisson independientes de tasa uno, siempre desde el origen $(0,0)$. Para un tiempo entero $n$, $k$ columnas desde la columna cero inclusive y $\ell_k=n/k$, sean
$$
           X_{n,k}'=\frac{h_{G_k}(n,k)-k g(\ell_k)}
                                      {\sqrt{\ell_k}\,k^{1/3}},
                \qquad E_{n,k}'=\widehat Y_k'(0,0;0,1)
$$
con $Y_k'$ el campo reiniciado de OSBD de [172, §1] en esas escalas, mismo origen. Los perfiles y perturbaciones pueden elegirse por separado como en [170, §1] con $B_0$ fijo y se incluyen las unidades de esa nota. Sea $f=\tanh$ y $\pi$ la ley de Tracy–Widom GUE. Fijemos $C_0>0$.

**Ventanas elegidas en un tiempo.** Para $0<a<b<1$ fijos hay $\eta>0$ tal que, casi seguramente para todo $n$ grande, para todos los enteros
$$
          n^a\le K\le n^b,\qquad
            1\le L\le C_0 K^{2/3}\log(2+n),
$$
existe un entero $j$ con $[j,j+L-1]\subset[K,2K]$ para el cual
$$
    \frac1L\sum_{k=j}^{j+L-1} f(V_{n,k})\ge \pi f+\eta
                       \qquad(V=X',\ E').                        \tag{1}
$$
El acierto en ese intervalo es simultáneo para ambas opciones y para todos los perfiles y perturbaciones admitidos.

**Una ventana prefijada por tiempo.** Para $0<\alpha<1$ fijo tomemos $j_n=\lfloor n^\alpha\rfloor$ y una sucesión determinista de longitudes enteras
$$
                   1\le L_n\le C_0 j_n^{2/3}\log(2+n).
$$
Hay $\eta>0$ tal que, casi seguramente para todo $N$ grande, existe $n\in[N,2N]$ entero para el cual se cumple (1) con $j=j_n,L=L_n$ y la misma simultaneidad. El evento de probabilidad uno puede depender de la sucesión de longitudes. En particular ni siquiera la convergencia débil casi segura a las leyes deterministas de [171] y [172] vale en general con longitudes de ese orden. Cuando además $L_n/j_n^{2/3}\to\infty$, por [173] sí vale la convergencia en probabilidad para esas muestras prefijadas.

## 2. Muchas muestras en direcciones separadas

Fijemos $0<a<b<1$, $K\in[N^a,N^b]$, $\ell=N/K$, $\Lambda=\log(2+N)$. Consideremos $p$ muestras deterministas con
$$
             n_i\in[N,2N],\qquad K\le j_i\le 3K,\qquad
             1\le L_i\le C_2 K^{2/3}\Lambda,\qquad
                  N^\delta\le p\le N^2
$$
para $\delta>0$ fijo. Los tiempos, inicios y longitudes son enteros. Supongamos que para $i\ne i'$ se cumple
$$
       |n_i/j_i-n_{i'}/j_{i'}|\ge c_0\ell K^{-1/3}\Lambda^2        \tag{2}
$$
con $c_0>0$ fijo. Afirmamos que para alguna $\eta>0$ según los parámetros fijos se tiene (1) en al menos una muestra con fallo $O_A(N^{-A})$ para todo $A$.

En cada muestra las direcciones $n_i/k$, $j_i\le k<j_i+L_i$, distan a lo sumo $C\ell K^{-1/3}\Lambda$ de $n_i/j_i$. Por tanto entre muestras se conserva (2) con $c_0/2$ en lugar de $c_0$. Sean $X_{n_i,k}$ las variables canónicas de visitas completas de [170, (1)] con esas duraciones y desde la columna cero. Construiremos una copia de la **muestra entera** de cada $i$, con las mismas dependencias internas de los $X_{n_i,k}$ en todos sus índices.

Usamos la construcción de [170, §3] con las siguientes modificaciones. El sistema para la muestra $i$ conserva los relojes originales en la unión, para todos sus $k$, de las regiones
$$
 \begin{split}
        &q< r\le k,\qquad
          |t-r n_i/k|\le M\ell(\Lambda^{1/3} r^{2/3}+\Lambda),\\
        &q=\lceil M_1 K/\Lambda^5\rceil ,
 \end{split}                                                       \tag{3}
$$
donde $r=1$ es la columna cero y $t$ es tiempo físico. Fuera de la unión se usan relojes nuevos comunes a la muestra y privados para ella. Por (2) esas uniones son disjuntas para $M_1$ grande según $M,c_0$, pues para $r>q$,
$$
        (c_0/2)r K^{-1/3}\Lambda^2
                       >2M(\Lambda^{1/3}r^{2/3}+\Lambda).
$$
Por tanto las copias son independientes entre muestras.

Para un $A$ dado se fija primero $M$ suficientemente grande por [168, (4)], en los sistemas original y copiados. Con fallo $O_A(N^{-A})$ las cadenas óptimas están en los tubos indicados sin la restricción $r>q$, y el tiempo hasta el corte tras $q$ filas es comparable con $q\ell$ porque $q/\Lambda\to\infty$. Mediante [167, (1)] en el tramo inicial entre los mismos cortes y en los dos sentidos, todas las alturas canónicas de las copias difieren de las originales normalizadas a lo sumo en
$$
                  C_A\Lambda^{2/3}(q/K)^{1/3}\le C_A'/\Lambda .
$$
Se han elegido los grados y exponentes de fallo para la unión polinómica, como en [170, §3]. La sustitución es válida porque para cada $k$ la región conservada contiene todo su propio tubo fuera de las $q$ primeras filas. No se pide que los tubos sean disjuntos dentro de la muestra.

Como $L_i/j_i^{2/3}\le C_2\Lambda$, por [174, (1)] cada copia tiene probabilidad al menos $N^{-\delta/2}$ de que la media de $f$ en sus variables canónicas supere $\pi f+c\epsilon$, para un $\epsilon>0$ fijo suficientemente pequeño. En efecto se aplica aquella nota con exponentes $a'<a$, $b'>b$ en $(0,1)$ y se elige $\epsilon$ de modo que se satisfaga su hipótesis y que $C\epsilon(1+C_2\Lambda)\le(\delta/4)\log N$ para $N$ grande. El factor fijo $c\epsilon$ se absorbe en otra potencia $N^{-\delta/4}$. Por independencia la probabilidad de que ninguna alcance esa cota es a lo sumo $\exp(-N^{\delta/2})$.

## 3. Altura y campo con un mismo origen

[170, (4)] compara $X_{n,k}$ con $X_{n,k}'$ a costo $o(1)$ simultáneo en los originales, con la misma convención de fallo arbitrario. Se toma [170] con el parámetro $n=n_i$, el entero de escala $K'=j_i$ y los exponentes $a',b'$ ya ampliados. Para las alturas de campo con unidades nominales se usa el mismo cálculo de [173, §2] en
$$
                   z_k=(0,0;1/(2k^{2/3}),1-1/k).
$$
En efecto, allí el campo nominal de OSBD equivale a una de las $X_{n,k}'$ más $c_{n/k}/s_k(n/k)=O(k^{-1/3})$. Por [170, (4)] se puede pasar al campo canónico en $z_k$, cambiar el punto a $z=(0,0;0,1)$ por [172, (4)] y volver por [170, (4)] a cualquier versión del campo reiniciado permitida. El módulo de [172] se puede pedir sobre todo $[j_i,2j_i]$. Los tres costos son $o(1)$ simultáneos con fallo de orden arbitrario, pues $\rho=1/k$ y $\xi=1/(2k^{2/3})$ en [172]. El punto $z$ es vértice de la malla de interpolación de [172, §1]. Esto justifica el uso del mismo origen en (1), a pesar de la columna extra de la caja en $z$.

Con $f$ de Lipschitz, las pérdidas de §§2–3 se absorben tomando $\eta=c\epsilon/2$ para $N$ grande. Hemos probado la afirmación de §2. Su evento en los originales se puede expresar pidiendo una desviación de una media canónica y la comparación simultánea de §3, sin usar copias en la definición final.

## 4. Elección de las muestras

Para la primera afirmación tomamos $N=n$. Para $K,L$ fijos en el rango, en $[K,2K-L+1]$ tomamos una progresión de $j_i$ de paso $\lceil K^{2/3}\Lambda^2\rceil$ empezando en $K$ y hasta el último término posible. Se cumple (2) con $c_0=1/4$ por la diferencia de los recíprocos. Hay al menos $N^{a/4}$ términos para $N$ grande. Basta aplicar §2, unir los fallos sobre los posibles $K,L$ y sumar en $n$.

Para la segunda tomamos $0<a<\alpha<b<1$, $K=\lfloor N^\alpha\rfloor$ y usamos tiempos enteros en progresión desde $N+1$ para $N$ entero con paso $\lceil N K^{-1/3}\Lambda^2\rceil$ hasta $2N$. Hay al menos $N^{a/4}$ términos. Con $j_i=\lfloor n_i^\alpha\rfloor$ se cumplen los límites de §2 para cierto $C_2$. Además
$$
                n_i/j_i=n_i^{1-\alpha}+O(N^{1-2\alpha}).
$$
La derivada de $x^{1-\alpha}$ en $[N,2N]$ está minorada por $c_\alpha N^{-\alpha}$. De ahí (2), pues el error de piso es $o(\ell K^{-1/3}\Lambda^2)$. Aplicamos la conclusión de §2 y sumamos los fallos en $N$. Si $N$ es real se usa $[m+1,2m]\subset[N,2N]$ con $m=\lfloor N\rfloor$ en este último cálculo. No se requiere independencia entre diferentes valores de $N$.
