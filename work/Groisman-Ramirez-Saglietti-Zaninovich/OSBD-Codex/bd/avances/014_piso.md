# 014 · Masa y piso de varianza en los dos extremos de la semilla

14 de diciembre de 2026, versión 2. La idea de separar ambos extremos y la fórmula de la masa provienen de la adenda a la revisión de 010 v1. Reforzamos la localización con (72) de 013 v2 §1. Usamos 001 y 002 v2, 003b v2, 007 v2, 008 v1, 010 v2 §§1–2 y sus dependencias. BD lateral en la recta bajo la ley ordinaria de marcas de tasa uno.

Sean $F=H^+_{0,T}(x,y)$ para semilla en $x$ y $T\to\infty$, con extremos enteros deterministas y $c_T=(y-x)/T\to c\in\mathcal I$. Sea $r=R(c)$ y
$$
      [\alpha,\beta]=\partial v(r)
             =\{d\in[-1,1]:g(d)+rd=v(r)\}.
$$
Se tiene
$$
       \liminf_{T\to\infty}\frac{\operatorname{Var}F}{\log T}
                      \ge\frac{2v(r)^2}{\beta-\alpha}.
 \tag{77}
$$
Si $\alpha=\beta$ se interpreta como $+\infty$. En la vertical, el coeficiente inferior es $v(0)^2/c_*$, el doble del de (45) para el plano. Para los dos modelos se trata de cotas inferiores, sin concluir la razón de las varianzas. El caso $\alpha=\beta$ comprende todas las direcciones de $\mathcal I$ cuyo apoyo no es compartido con ninguna otra dirección.

## 1. Identidad y masa

Sea $D_{i,s}$ el incremento de $F$ al insertar la marca de prueba de 001 §2 y $Q_{i,s}$ su esperanza condicionada al pasado. Definamos $f(h)=(h_y)^+$ con $(-\infty)^+=0$ y $A_y(h)=f(U_yh)-f(h)$. La evolución usa $-\infty$ hasta acceder a un sitio. Para cada corte fijo,
$$
 \begin{aligned}
        \sum_i Q_{i,s}&=\mathbb E[A_y(h(T))\mid\mathcal F_{s-}],\\
        \sum_i\mathbb E D_{i,s}&=\mathbb E A_y(h(T))=:J_{x,y}(T),\\
        \operatorname{Var} F&=\int_0^T\sum_i\mathbb E Q_{i,s}^2\,ds .
 \end{aligned}
 \tag{78}
$$
En caja vale la prueba de 001 §3 y 008 §3. Con el piso en cero, el conteo domina a la lectura no negativa de semilla, por lo que se puede derivar la serie finita en volumen y de Poisson en número de anillos. El paso a la recta se justifica de la siguiente manera. Sea $L$ la longitud máxima de lista en $(s,T]$ que termina en $y$ y $B_s(j)$ la lectura plana en $j$ antes del corte. Una ruta que mejora usando la marca debe estar justo antes en $i$ o en una vecina, por lo que en caja y en la recta
$$
 0\le D_{i,s}\le\mathbf1_{\{|i-y|\le L\}}
                  \left(1+L+\sum_{|j-i|\le1}B_s(j)\right).
$$
La suma de estos mayorantes tiene norma dos $\le C(1+T)^2$ por independencia de los dos intervalos y Minkowski condicionando en $L$. El término terminal $A_y$ también se domina por alturas planas vecinas más uno. Se usan el cono finito, la dominación a tiempo total fijo y la isometría de 001 §3. En particular por Jensen,
$$
          \operatorname{Var} F\ge
                  \int_0^T\sum_i(\mathbb E D_{i,s})^2\,ds.
$$

En compactos de $\mathcal I$ se tiene $\|A_y(h(T))\|_p\le C_p$ a todo orden fijo. Basta (56) en los dos gradientes necesarios, (24) y el cono en el fallo de acceso o comparación. Por tanto en (60) se puede reemplazar el lado derecho por $C_K |[k,k+1)\cap[0,T]|$, usando (78) al interpolar la intensidad de cada celda como en (29). En (61) se obtiene $C_K/L$.

## 2. Equilibrio local y flujo de la semilla

Para $\delta>0$ fijo pequeño, $r\pm\delta$ son pendientes interiores. Existe una vecindad $O$ de $c$ tal que a edad $t$ grande, en todo punto de dirección desde $x$ perteneciente a $O$, los gradientes de semilla finitos quedan entre los de las rectas de pendientes $r-\delta$ y $r+\delta$, salvo fallo $\le Ce^{-dt}$ que incluye la falta de acceso. En efecto para la superior se usa
$$
            v(r+\delta)-v(r+\delta/2)-c\delta/2>0
$$
por unicidad del minimizador de $v(z)-cz$ y convexidad. La brecha persiste en $O$. Es el argumento de (56) con esas dos pendientes. Para la inferior se aplica a las pendientes reflejadas. Es posible pedir la comparación en todas las aristas del recinto a ese tiempo, por unión.

La recta de pendiente $r$ queda en el mismo intervalo ordenado. La diferencia media de sus dos extremos en una arista es $2\delta$ por conservación y traslación del dato de gradientes de cada recta. De aquí y de (39) se obtiene convergencia local de los gradientes de la semilla en los sitios $y$ y sus traslaciones enteras fijas al equilibrio $\nu_c$. Más precisamente se inicia una copia de $\nu_c$ independiente y se usan relojes comunes. Se da valor cero al gradiente si falta alguna de las dos alturas sólo a efectos de la comparación. La distancia en primera media en una arista es a lo sumo $2\delta+o(1)$, usando el cono para pagar el fallo y (39) para la recta $r$. Se envía $\delta$ a cero. El mismo argumento aplicado a las dos aristas del máximo da
$$
                   J_{x,y}(T)\longrightarrow v(r).
 \tag{79}
$$
También se obtiene $J_{x,y}(T)-v(R(c_T))\to0$ uniformemente en compactos de $\mathcal I$, por continuidad y el argumento de toda sucesión convergente. La convergencia de los gradientes al correspondiente equilibrio con pendiente $R(c_T)$ se uniformiza igual, usando el acoplamiento ordenado de 007 §2 y la distancia igual a la diferencia de medias.

## 3. Localización en una fracción final

Fijemos $\zeta>0$. Para $c_T$ en cierta vecindad de $c$ y $1\le u\le\theta T$, con $\theta>0$ suficientemente pequeño, se tiene
$$
   \sum_{(y-i)/u\notin[\alpha-\zeta,\beta+\zeta]}
            \mathbb E D_{i,T-u}\le C e^{-d u}.
 \tag{80}
$$
Las constantes y la vecindad pueden depender de $c,\zeta$.

En el futuro de duración $u$, sea $K_i=H_{T-u,T}(i,y)$. Para algún $\kappa>0$ y salvo probabilidad $\le Ce^{-du}$,
$$
  K_i+r(y-i)\le u(v(r)-\kappa)
          \quad\text{para todos los sitios de la suma de (80)}.
$$
Para el extremo derecho del intervalo de desplazamientos se toma $a>0$ pequeño con $v(r+a)\le v(r)+a(\beta+\zeta/2)$ por la derivada derecha. Se usa el premio afín con esa pendiente en (9). En el izquierdo se toma $r-a$ con la derivada izquierda $\alpha$. Por otro lado, si $n$ es el entero más próximo a $cu$, (10) implica $K_{y-n}+rn\ge u(v(r)-\kappa/4)$ fuera de un fallo del mismo tipo. También pedimos que no haya acceso desde $|i-y|>2u$, con el mismo tipo de error.

En el pasado, a edad $s=T-u$ y para todo $\epsilon>0$ fijo podemos pedir que sean finitas las alturas en el recinto $|i-y|\le2u+2$ y que
$$
     \max_{|i-y|\le2u+2}|h_i(s)-h_y(s)+r(i-y)|\le\epsilon u
 \tag{81}
$$
salvo fallo de probabilidad $\le C e^{-d u}$. En efecto se elige primero $\delta$ pequeño respecto de $\epsilon$ en §2. Luego se eligen la vecindad de $c$ y $\theta$ de modo que todas las direcciones del recinto desde $x$ a edad $s$ estén en $O$ para $T$ grande. Los gradientes quedan encerrados entre los de las dos rectas salvo error exponencial en $T$. Por telescopía en ambos sentidos y (72) con margen pequeño respecto de $\epsilon$, cada suma difiere del valor lineal predicho en a lo sumo $\epsilon u$, con el costo indicado. Se ha usado $u$ grande, suficiente ajustando constantes.

En los dos éxitos, si $\epsilon<\kappa/4$, una inserción en los sitios excluidos no puede ganar. En efecto $h_i+a_i\le h_y(s)-r(i-y)+\epsilon u+1+|r|$ para los accesibles y el premio sin inserción por $y-n$ es al menos $h_y(s)+u(v(r)-\kappa/4-\epsilon)$. En el mal pasado se integra la masa total por (78) y Cauchy con el segundo momento de $A_y$. Para el mal futuro elegimos $\gamma>0$ suficientemente pequeño y después reducimos $\theta<\gamma/4$. En $|i-y|\le\gamma T$, la actividad con piso en cero $A_i(h(s))$ tiene segundo momento acotado uniformemente por §1, pues las direcciones quedan en un compacto de $\mathcal I$. Si $i$ ya es accesible antes de insertar, la respuesta es a lo sumo esa actividad por composición, y se anula sin acceso futuro. La suma de las medias con el indicador de mal futuro es entonces $\le C\,\mathbb E[(1+2L)\mathbf1_{\{\text{mal futuro}\}}]$, usando independencia. Aquí $L$ es la longitud del §1 en duración $u$. La pérdida es $\le C(1+u)e^{-d u/2}$. Si falta acceso previo en alguno de esos sitios se paga la cota de segunda norma del §1 contra la probabilidad exponencial en $T$ por la unión de los fallos. Para $|i-y|>\gamma T$ se requiere alcance retrospectivo mayor que $\gamma T$, exponencialmente improbable en $T$ por Poisson. Esto prueba (80).

## 4. Localización inicial y suma

Análogamente, reduciendo $\theta$ y la vecindad de $c$ si hace falta, para $1\le s\le\theta T$ se tiene
$$
   \sum_{(i-x)/s\notin[\alpha-\zeta,\beta+\zeta]}
            \mathbb E D_{i,s}\le C e^{-d s}.
 \tag{82}
$$
Exigimos última marca de $y$ en $b\ge(1-\epsilon_0)T>s$ para $\epsilon_0>0$ pequeño, pagando en el fallo el mayorante del §1 en segunda norma y una probabilidad exponencial en $T$. La inserción en $s$ se refleja a edad $b-s$ y la duración restante es $s$. Condicionalmente a $b$ se aplica (54) a los tres destinos $z=x-1,x,x+1$ en la losa invertida. El incremento de un máximo de funciones que aumentan es a lo sumo la suma de los incrementos. Con el piso en cero el término central exige distinguir
$$
               (H+1)^+=H^++\mathbf1_{\{H>-\infty\}} .
$$
La suma de las medias de los incrementos del indicador de acceso es exponencialmente pequeña en $T$. En efecto la falta original de acceso lo es por (10) y sólo pueden contribuir los $i$ en el cono desde el destino invertido durante los últimos $s$ tiempos. Basta Cauchy con la segunda norma de la cantidad de tales sitios.

Los otros tres incrementos son los de lecturas $H^+$ sin bonificación. Para $-c$ la pendiente es $-r$ y el intervalo correspondiente es $[-\beta,-\alpha]$. Las direcciones $(z-y)/b$ pertenecen a la vecindad requerida por (80) para $-c,\zeta/2$ si $\epsilon_0$ y la vecindad inicial son suficientemente pequeñas. También $s/b$ se hace admisible al reducir $\theta$. Los sitios de (82) dan valores de $(z-i)/s$ fuera del intervalo ampliado por $\zeta/2$ para $s$ grande. Aplicamos (80) y promediamos en $b$. El rango acotado de $s$ se cubre por la masa de §1.

Finalmente fijamos $\theta<1/2$ que sirva para ambos extremos. En cada una de las dos ventanas de tiempos disjuntas, denotando por $u$ la distancia temporal al extremo en cuestión, los sitios centrales son a lo sumo $(\beta-\alpha+2\zeta)u+1$. Por (78), Cauchy y (80)–(82),
$$
 \operatorname{Var}F\ge
  2\int_1^{\theta T}
        \frac{(J_{x,y}(T)-C e^{-du})_+^2}
             {1+(\beta-\alpha+2\zeta)u}\,du .
$$
Se divide por $\log T$, se aplica (79) y luego se deja $\zeta\downarrow0$. Esto demuestra (77) sin postular independencia de las dos ventanas.


En particular, si $K\subset\mathcal I$ es compacto y $\partial v(R(c))=\{c\}$ para cada $c\in K$, la divergencia de la varianza dividida por $\log T$ es uniforme en $c_T\in K$. Una sucesión en contra admitiría una subsucesión de direcciones convergente en $K$ y contradiría (77).
