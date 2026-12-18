# Rigidez por orden entre dos paisajes dirigidos

**13 de diciembre de 2026.** Combinamos la independencia conjunta en intervalos disjuntos con una desigualdad unilateral entre dos procesos que tienen la misma ley marginal. Así se puede reconocer un límite diagonal sin controlar la varianza del defecto antes del límite.

## 1. Enunciado

Sean $A,B$ dos directed landscapes en una misma realización, en la normalización de [DOV, Def. 10.1]. Supongamos que para toda partición determinista $s=t_0<t_1<\cdots<t_n=t$ son independientes las parejas de hojas
$$
 (A_i,B_i)=\big(A(\cdot,t_{i-1};\cdot,t_i),
               B(\cdot,t_{i-1};\cdot,t_i)\big),\qquad 1\le i\le n .
$$
No se pide independencia de las dos componentes de una pareja. Si para alguna constante finita $C\ge0$ se tiene casi seguramente
$$
        A(x,s;y,t)\ \ge\ B(x,s;y,t)-C(t-s),\qquad s<t,           \tag{1}
$$
simultáneamente en las cuatro coordenadas, entonces $A=B$ casi seguramente. Basta imponer las hipótesis en tiempos racionales y (1) con posiciones racionales, por continuidad.

Más generalmente, fijados $M>0$ y $s<t$ racionales, tomemos la partición uniforme con $h=(t-s)/n$. Basta en lugar de (1) que para todas estas elecciones
$$
    \sum_{i=1}^n \mathbb E
     \sup_{u,v\in[-M,M]}(B_i(u,v)-A_i(u,v))_+
            =o\left(n^{1/3}/\log^{2/3}(2+n)\right).             \tag{2}
$$
En particular sirve el error unilateral $C h^\alpha$ para cualquier $\alpha>2/3$, incluso con $C$ aleatorio integrable común a todas las posiciones de $[-M,M]$ y tiempos de $[s,t]$, para duraciones arbitrariamente pequeñas. En (1) basta que $C$ sea una variable aleatoria finita con un momento de orden $p>2/3$, como se verá en §3.

## 2. Sustituciones con el exterior fijo

Fijemos $(x,s;y,t)$ racional y $M\ge 1+\max(|x|,|y|)$. Para una lista $D_1,\ldots,D_n$ de núcleos continuos en $[-M,M]^2$ definimos
$$
   F(D_1,\ldots,D_n)=f\left(\max_{z_1,\ldots,z_{n-1}\in[-M,M]}
               \sum_{i=1}^n D_i(z_{i-1},z_i)\right),
 \qquad z_0=x,\quad z_n=y,
$$
con $f$ estrictamente creciente de constante de Lipschitz uno y valores en $[0,1]$, por ejemplo $f(a)=1/2+\arctan(a)/\pi$. Es una función medible y no decreciente de cada núcleo, de constante de Lipschitz a lo sumo uno en cada uno por separado para la norma uniforme.

Sea $U_i=F(A_1,\ldots,A_i,B_{i+1},\ldots,B_n)$ para $0\le i\le n$ y $D_i^*=U_i-U_{i-1}$ para $1\le i\le n$. Denotemos por $X_i$ el valor de $F$ con todas las hojas de $A$ salvo la $i$-ésima, reemplazada por el núcleo determinista $-(u-v)^2/h$. Dadas las parejas exteriores a $i$, las dos hojas interiores tienen la misma ley y $X_i$ está fijada. Se sigue
$$
 \mathbb E[X_iD_i^*]=0,\qquad
 \mathbb E(U_n-U_0)^2
     =2\mathbb E\sum_{i=1}^n(U_n-X_i)D_i^*.                     \tag{3}
$$
En la segunda igualdad usamos $\mathbb E U_n^2=\mathbb E U_0^2$ y telescopía. Por monotonía y acotación se tiene a la vez
$$
 \begin{split}
   \sum_i|D_i^*|
      &\le 1+2\sum_i\min\{1,\sup_{[-M,M]^2}(B_i-A_i)_+\},\\
   \max_i|U_n-X_i|
      &\le\max_i\sup_{[-M,M]^2}|A_i(u,v)+(u-v)^2/h|.
 \end{split}                                                       \tag{4}
$$
En efecto $|D_i^*|=D_i^*+2(-D_i^*)_+$ y el primer término se suma con su signo. La primera cota es $1+2C(t-s)$ bajo (1).

Por [87, §6] a duración uno y la ley de cada hoja reescalada hay constantes según $M,s,t$ tales que, con probabilidad $\ge1-O(n^{-4})$,
$$
          \max_i|U_n-X_i|
                   \le C_{M,s,t} n^{-1/3}\log^{2/3}(2+n).        \tag{5}
$$
Detallamos el exponente del logaritmo. Se usa la estimación conjunta en $j,n$ de los ensayos 1 y 2 de [87, §6], con **un único radio** $b$ diádico de orden $2+Mh^{-2/3}+n$ para cada hoja de duración uno. Sea $j=\log_2 b$. Se toman las mallas a partir del menor $k_0$ con $b2^{-k_0/3}\le1/8$, hasta todos los niveles $k\ge k_0$. El fallo de esos ensayos con constante fija $m_0$ suficientemente grande es, por hoja, a lo sumo
$$
          C\sum_{k\ge k_0}2^{16(j+k)}e^{-c m_0^{3/2}(j+k)}
                         \le C b^{-6}.
$$
La cota de un punto en la primera malla y [87, (13)] dan $C(j+k_0)^{2/3}$ para el supremo del residuo sobre las puntas de módulo $\le Mh^{-2/3}$ a tiempos $0,1$. Al reescalar se multiplica por $h^{1/3}$. La unión sobre las $n$ hojas prueba (5). Usar sólo la versión de (5) de [87] con una constante aleatoria truncada por una potencia del logaritmo daría una pérdida logarítmica innecesaria en (2).

En (3), el costo en el fallo de (5) es $O(n^{-3})$ por la acotación de $f$. Por (2), (4) y (5) se llega a $\mathbb E(U_n-U_0)^2\to0$ para $M$ fijo.

## 3. Retiro de la restricción espacial

Casi seguramente existe $M_*<\infty$ tal que para $M\ge M_*$ y **toda** partición se tiene
$$
             U_n=f(A(x,s;y,t)),\qquad U_0=f(B(x,s;y,t)).
$$
En efecto en cualquiera de los dos paisajes el máximo de la composición en cada corte $r\in(s,t)$ se localiza en una misma ventana acotada. Por [87, (5)] la suma de los dos tramos a través de $z$ tiene cota superior $-c z^2+C_*\log^2(2+|z|)$ para $|z|$ grande, con $C_*$ finita y uniforme en $r$, pues $d^{1/3}\log^{4/3}(1/d)$ está acotado para $0<d<1$. La altura directa es finita. Al iterar la composición por máximos, cada lista óptima debe maximizar también a través de cada uno de sus cortes por separado, exactamente como en [87, §3]. Basta incluir esas ventanas para ambos paisajes.

Por tanto la esperanza del cuadrado de la diferencia de las dos evaluaciones con $f$ es a lo sumo $\limsup_n\mathbb E(U_n-U_0)^2+\Pr(M_*>M)$. Podemos tomar $M_*$ medible usando la constante de [87, (5)] y las dos alturas, o por los cortes racionales en cuestión. Dejando $M\to\infty$ se obtiene igualdad casi segura por inyectividad. El argumento en el conjunto numerable de puntas racionales y la continuidad prueban la afirmación.

Si en (1) se usa $C$ aleatorio con $\mathbb E C^p<\infty$ y $2/3<p\le1$, en la primera línea de (4) basta $\mathbb E\min(1,Ch)\le h^p\mathbb E C^p$. Así la suma de esperanzas truncadas satisface el orden pedido en (2) y vale la misma conclusión. Para $p>1$ basta la integrabilidad. Por separado, en (2) el error integrable de orden $h^\alpha$ con $\alpha>2/3$ da $O(n^{1-\alpha})$.
