# Representación de la hoja por las líneas en dos semiejes

**13 de diciembre de 2026.** La inversión de [DOV, Lema 5.3] se puede aplicar justo antes de la primera salida. La función de los datos invertidos que interviene en los pesos es también una función del pasado de las líneas ordenadas originales. Condicionando en las alturas al corte se obtiene una fórmula en ley para toda la hoja en un cuadrado en términos de un solo conjunto de líneas cerca del tiempo central.

**Antecedente.** La fórmula es la de [D. Dauvergne y F. Syed, *Down-the-middle isometries for the Airy and KPZ sheets*, Teo. 1.1, (1.2)](https://arxiv.org/pdf/2609.26902v1#page=4). En efecto $-I_j(A;x)$ en (1) abajo es el máximo de $(0,j)$ a $(x,1)$ en las curvas $A_i(-\,\cdot)$. Véanse también [DS, (4.6)–(4.8) y Lema 4.10] para la versión finita, [DS, Lema 4.9] para tensión y el final de [DS, prueba del Teo. 1.6, p. 45] para la cola exponencial en el límite. Incluimos una derivación por [DOV, Lema 5.3] y el argumento de [76], para disponer del error explícito de la truncación en las leyes **finitas** en (4) y (7).

## 1. La fórmula

Sea $R\ge1$. Para un conjunto de curvas reales continuas $A_i$ en $[-2R,2R]$ y $0\le x,y\le2R$, definamos
$$
 \begin{split}
  I_j(A;x)&=\min_{-x=t_0\le\cdots\le t_j=0}
            \sum_{i=1}^j (A_i(t_i)-A_i(t_{i-1})),\\
  L_j(A;y)&=\max_{0=t_0\le\cdots\le t_j=y}
            \sum_{i=1}^j (A_{j+1-i}(t_i)-A_{j+1-i}(t_{i-1})),\\
  \Gamma_k(A)(x,y)&=\max_{1\le j\le k}
                 \{ A_j(0)-I_j(A;x)+L_j(A;y)\}.
 \end{split}                                                       \tag{1}
$$
Los índices crecen en el mínimo y decrecen en el máximo. El mapa toma valores en $C([0,2R]^2)$ por parametrización en símplices compactos. Es Lipschitz de constante $\le 4k+1$ para la norma uniforme sobre las primeras $k$ curvas.

Sea $\mathcal A$ el conjunto de líneas de Airy **con** la parábola, en la normalización de [DOV, Teo. 2.1]. La ley de la hoja de Airy $\mathcal S$ de [28, §1] en el cuadrante $x,y\ge0$ es la de
$$
                      \sup_{k\ge1}\Gamma_k(\mathcal A)(x,y).
                                                                    \tag{2}
$$
En cada cuadrado $[0,2R]^2$ la expresión se estabiliza simultáneamente para todas las puntas a partir de un índice finito aleatorio. Si $k\ge C_0(1+R)^3$,
$$
  \Pr\{\Gamma_k(\mathcal A)\ne\sup_{j\ge1}\Gamma_j(\mathcal A)
                        \text{ en el cuadrado}\}\le C e^{-ck}.    \tag{3}
$$
Aquí y más abajo se trata de la ley conjunta en el cuadrado, sin exigir una identificación con un acoplamiento preexistente de la hoja y las líneas. Por traslación diagonal basta el cuadrante para tratar en ley cualquier compacto. El centro del corte no se traslada dentro de una misma realización de (1).

## 2. Versión finita

Con $32(R+1)\le m^{1/3}$ y $W$ las líneas ordenadas desde cero de [28, §1], sea
$$
 A_i^{(m)}(v)=m^{1/6}\big(W_i(1+2v m^{-1/3})-2\sqrt m-2v m^{1/6}\big).
$$
Para $1\le k<m$ formamos $\mathcal Y_k$ como $Y_k$ de [76, §1], salvo que el corte está en tiempo físico **uno** en vez de $1-2m^{-1/3}$. En particular se exige haber llegado a las primeras $k$ líneas a más tardar al pasar por ese tiempo. Para $m$ tomamos $\mathcal Y_m=P_m$ en la realización ordenada. Aumentar el tiempo de corte amplía el conjunto de caminos permitidos. Por [76, (2)],
$$
       \Pr\{\mathcal Y_k\ne P_m\}\le C e^{-ck}
                        \qquad(C_0(1+R)^3\le k<m).              \tag{4}
$$
Afirmamos la igualdad conjunta
$$
         (\mathcal Y_k)_{1\le k<m}
                     \ \stackrel{\rm ley}{=}\
           (\Gamma_k(A^{(m)}))_{1\le k<m}.                       \tag{5}
$$
No necesitaremos la identidad de primer paso de [DOV] con $k=m$.

**Condicionamiento en el corte.** Para $u=2x m^{-1/3}$ sea
$$
           F_j(x)=W[(u,m)\to(1,j)] .
$$
La familia $F=(F_j)_{j<m}$ es medible respecto de la restricción de $W$ hasta tiempo uno. En particular es condicionalmente independiente de la trayectoria futura de $W$ dado el vector $W(1)$, por la ley de Dyson de [28, §1]. En la construcción de $W$ desde los movimientos libres originales, sea $W^*$ el conjunto de líneas invertidas desde tiempo uno, con la normalización de [76, §3]. Por [DOV, Lema 5.3], para todos los $x$ y $j<m$,
$$
             F_j(x)=W_j(1)-W^*[(1-u,1)\to_{\rm f}(1,j)] .        \tag{6}
$$
Las dos familias de líneas satisfacen $W^*(1)=W(1)$ por la conservación de las sumas de los máximos disjuntos de [76, (4)] y tienen la misma ley en $[0,1]$. Por tanto el par $(F,W(1))$ tiene la misma ley que $(F',W(1))$, donde
$$
             F'_j(x)=W_j(1)-W[(1-u,1)\to_{\rm f}(1,j)] .
$$
Como $F'$ también se lee en el pasado de $W$, los triples que se obtienen agregando la restricción futura de $W$ a esos dos pares tienen la misma ley. Se usa esta independencia condicional para las funciones $F,F'$ del pasado ordenado. No se presupone que los movimientos originales hasta tiempo uno sean condicionalmente independientes del futuro de $W$ dado $W(1)$.

**Cálculo de las unidades.** Para calcular $\mathcal Y_k$ se maximiza en $j\le k$ la suma de $F_j(x)$ y el último paso de $(1,j)$ a $(1+2y m^{-1/3},1)$ por las primeras $j$ líneas. Podemos sustituir simultáneamente las $F_j$ por las $F'_j$ en ley. Al multiplicar por $m^{1/6}$, $W_j(1)$ aporta $2m^{2/3}+A^{(m)}_j(0)$. La parte afín del mínimo que se resta aporta $-2x m^{1/3}$ y la del máximo que se suma $2y m^{1/3}$. Juntas son exactamente las correcciones de [28, (1)] tras el término constante. El resto es (1) de esta nota. Esto prueba (5).
## 3. Estabilización y consecuencia en variación

Para $k<j$ fijos y $k\ge C_0(1+R)^3$ se aplica [DOV, Teo. 2.1] en las primeras $j$ líneas al hacer $m\to\infty$. El evento de diferencia entre las dos imágenes por $\Gamma_k,\Gamma_j$ es abierto por continuidad. Por (4)–(5), monotonía de los máximos restringidos y la desigualdad para abiertos,
$$
                  \Pr\{\Gamma_k(\mathcal A)\ne\Gamma_j(\mathcal A)\}
                                                \le C e^{-ck}.
$$
Al aumentar $j$ los eventos son crecientes, lo que da (3). Haciendo $k\to\infty$ se obtiene estabilización casi segura en cada cuadrado, simultáneamente en los de radio entero por intersección numerable. La función límite es continua. Para todo ensayo continuo de módulo $\le1$, las esperanzas en $P_m$ y $\Gamma_k(A^{(m)})$ difieren en $\le2 C e^{-ck}$ por (4)–(5). Pasando al límite en $m$ por [DOV, Teos. 1.3 y 2.1] y después en $k$ resulta (2).

Más generalmente para alturas $M\ge m$ y $C_0(1+R)^3\le k<m$, denotemos por $\mathcal P_j$ la ley de $P_j$ en $[0,2R]^2$ y por $\mathcal B_{j,k}$ la ley de las primeras $k$ líneas $A^{(j)}$ en $[-2R,2R]$. Se admite $M=\infty$ con los límites mencionados. Entonces
$$
  \|\mathcal P_m-\mathcal P_M\|_{\rm var}
     \le C' e^{-ck}+\|\mathcal B_{m,k}-\mathcal B_{M,k}\|_{\rm var}.
                                                                    \tag{7}
$$
Basta aplicar (1) a las dos leyes de líneas y usar (3)–(5) para los términos retirados. Las constantes son independientes de $m,M,R,k$. Para variación se requiere una aproximación en esa norma de la ley de las líneas interiores. Una aproximación uniforme con alta probabilidad da directamente una estimación para la norma de la diferencia de las imágenes en un acoplamiento, por la constante de Lipschitz de (1), pero el paso a variación de (7) requiere un argumento adicional.
