# Revisión independiente de [117] · Diferencias de cuatro valores

**13 de diciembre de 2026. Dictamen favorable.** Revisé [117](117_diferencias_mixtas_con_exigencias_previas.md), versión ae6c38970910ce94. Quedan justificadas (1)–(5) y la implicación (6) $\Rightarrow$ (7) bajo los insumos declarados. El control (6) es una hipótesis en esta nota. La distinción entre el valor absoluto dentro y fuera de la esperanza es indispensable.

## 1. Verificación determinista

Trabajo en viabilidad total. Para $F_{ab}=L_{S\cup I_a\cup J_b}$, el sumando de (2) es
$$
 F_{a-1,b-1}+F_{ab}-F_{a,b-1}-F_{a-1,b}.
$$
La doble suma da $F_{00}+F_{pq}-F_{p0}-F_{0q}$ con el signo de (1). Al sustituir $L_T=L-D_T$ se obtiene exactamente $D_{S\cup I}+D_{S\cup J}-D_S-D_{S\cup I\cup J}$. Para un orden $i_1,\ldots,i_n$ de $U$ y prefijos $U_k$,
$$
 D_U-\sum_{i\in U}c_i
 =-\sum_{k=2}^n \delta(i_k,U_{k-1}\mid\varnothing)
 =-\sum_{j<k}\delta(i_k,i_j\mid U_{j-1}).
$$
Cada pareja se cobra una vez. Así sale (3). La inclusión del máximo en (3) debe leerse como $\subseteq$, con igualdad permitida y admitiendo el conjunto vacío incluso para $|U|=2$.

Si el lado de $L_S+L_{S\cup I\cup J}$ es estrictamente mayor y los dos óptimos comparten una marca intermedia, se intercambian los tramos posteriores a ella. El primer requisito exclusivo queda en el prefijo de la cadena de todas las visitas impuestas y el segundo en su sufijo. Las dos nuevas cadenas realizan $S\cup I$ y $S\cup J$ con la suma original. Si es mayor el lado opuesto, los óptimos de $S\cup I$ y $S\cup J$ por el mismo intercambio dan una cadena que visita $S$ y otra que visita $S\cup I\cup J$. Para filas de $S$ a ambos lados del encuentro se usa la monotonía de las etiquetas y en su propia fila la marca común. Cada nueva cadena la conserva exactamente una vez. Ambos casos contradicen el signo estricto.

Para dos filas y signo positivo, todo óptimo de $S$ omite ambas. Si visitara $i$ se tendría $L_S=L_{S\cup\{i\}}$ y la otra diferencia sería no positiva. Para signo negativo, todo óptimo con $S\cup\{i\}$ omite $j$, pues en caso contrario se tendría $L_{S\cup\{i\}}=L_{S\cup\{i,j\}}$ y signo no negativo. Vale lo simétrico. Esta segunda posibilidad exige admitir dos testigos distintos en la definición de evitabilidad.

Como control de los signos, en la palabra de [primer problema, §2](../PRIMER_PROBLEMA_EJE.md) calculé para $(i,j,S)=(1,3,\{5\})$ los cuatro valores de (1), en el orden escrito, $(11,10,10,10)$. La interacción es uno aunque con $S=\varnothing$ todas las parejas dan cero. En la palabra $(2,2,1,2,1,3,1,1)$, para $(1,3,\varnothing)$ son $(4,3,4,4)$, con interacción negativa. Las comprobaciones finitas ilustran las dos ramas del argumento de intercambio.

## 2. Probabilidad y factores en (4)

Fijo $0<\tau<1/100$, $\tau<d<1/10$, $M\asymp\ell^{1+\tau}$, $\lambda\asymp\ell$, márgenes $\zeta M+O(1)$ y extremos deterministas. Uso filas de Poisson independientes de tasa uno. [06, (3)](06_puntaje_y_campo.md) para **visitas completas**, con pérdida $\xi<d-\tau$, da salvo fallo de toda potencia
$$
 D_{\rm total}\le C\ell^\tau+C_\xi\ell^\xi
       (1+\ell^{\tau/2}+\ell^{\tau-5/6})\le b=\ell^d.
$$
Esto implica viabilidad total en el acierto. La diferencia de (1) es la resta de dos incrementos de $D$ al imponer $i$, ambos en $[0,D_{\rm total}]$. Por tanto $W_{ij}\le b$ allí. En la excepción se aplica la misma cota con el total de marcas en lugar de $b$, usando la convención simultánea de cero en inviabilidad. Su norma $L^2$ es $O(M^2\lambda)$, suficiente por Cauchy–Schwarz aun después de las sumas polinómicas. No se une sobre subconjuntos. Cambiar el convenio para $c_i$ sólo es inocuo en estimaciones de medias, pagando la excepción si se cambia.

En [01, (1)](01_dos_omisiones.md) puede tomarse $c=\tau/2$ para el mínimo en altura y el exponente de presupuesto de esa nota igual a $d$. No se usa la restricción posterior de [01, §5] sobre dicho exponente. Los márgenes son mayores que $10\ell$ para $\ell$ grande. La primera cota de [01] paga para las distancias $\le C\ell^{1/8}$, sumando en ambos sentidos,
$$
 K b^{11}\ell^{-2+1/8}=K b^{11}\ell^{-1-5/6-1/24}.
$$
Un factor $b$ procede de acotar el tamaño de la diferencia.

Para $r=|i-j|>C\ell^{1/8}$ se puede fijar $h=\min(\lfloor r/4\rfloor,\lfloor\ell\rfloor)$ y centrar esas filas entre las dos ensayadas. Con $C\ge 8$ se tiene $\ell^{1/8}\le h\le\ell$ para $\ell$ grande. Todo corte de la franja dista $\gtrsim r$ de ambas filas, más que $100\lceil\Lambda^{12}\rceil$ de [01]. Las dos cadenas del lado mayor tienen déficit global $\le b$. Cada restricción a esa banda entre sus propios tiempos tiene déficit $\le b$ por sustitución. Se cumple
$$
 b/s_h\le \ell^{d-13/24},\qquad
 h^{-1/3}\sqrt{\Lambda+b/s_h}=o(1)
$$
en escalas de $\ell$. Ello permite [08, (2) y §3](08_geometria_minima.md) por duración y separación. El evento $W_{ij}>0$ en el acierto implica $V_{i,j}$ y un $T_f(b)$ de la **caja original** en la malla determinista de $O(\Lambda)$ cortes. Los cambios de $\lambda$ a $\ell$ en escalas y de logaritmos comparables sólo cuestan constantes fijas admitidas en el umbral. Se aplica la segunda cota de [01, (1)] a cada corte sin condicionar a $S$ ni a sus testigos. Con la potencia de entrada menor que $\epsilon$ se obtiene $C_\epsilon b^{12}\ell^{-2+\epsilon}/s_h$ por par, incluido el factor $b$ del valor.

Para $l\le\ell$, $\sum_{r\le l}1/(\sqrt\ell\, r^{1/3})\lesssim l^{2/3}/\sqrt\ell$. Para $l>\ell$ se agrega $(l-\ell)/\ell^{5/6}$ y el total es $O(l/\ell^{5/6})$. Al sacar $b^{12}\ell^{-1-5/6+\epsilon}$ quedan exactamente los factores de (4), absorbiendo los logaritmos de las distancias cortas. La prueba es uniforme en los índices deterministas en el intervalo central. No se ha tomado un supremo espacial dentro de una media puntual.

## 3. Árbol y reducción con signo

Con los exponentes de §3, $R/M=O(\ell^{-4\delta})$, $m/l_0=O(\ell^{a-c})=o(1)$ y $R/\ell\asymp\ell^\alpha$. Cada hijo de un nodo interno tiene al menos $l_0/2-O(1)$ filas, de modo que caben los recortes de $4m$. Hay $O(R/l_0)$ hojas y nodos internos, sin factor de profundidad adicional. Todos los $D_P$ se evalúan en la misma caja original.

El telescopado da $D_U=\sum_{\text{hojas }J} D_J-\sum_P\delta(A_P,B_P\mid\varnothing)$. Esto fija el signo positivo de la corrección en (5). En (2) para cada nodo se enumeran primero las filas conservadas en cada hijo. Todo par conservado aparece con las mismas exigencias previas en ambos cálculos. El resto se domina por $W_{ij}$ cobrando a cada fila retirada los pares que la contienen. Los dos errores en las unidades $q_R\ell^{-5/6}$ son
$$
 \begin{split}
 &C_\epsilon\ell^{12d+\epsilon}(\ell^{-1/24}+\ell^{-2a/3}),\\
 &C_\epsilon\ell^{12d+\epsilon}(m/l_0)(\ell^{-1/24}+R/\ell)
       \lesssim C_\epsilon\ell^{12d+\epsilon+a-c+\alpha}.
 \end{split}
$$
En la primera línea se aplicó (4) a las $R$ filas con $l=l_0$, en la segunda a $O(m R/l_0)$ filas contadas con multiplicidad con $l=R$. Se tiene $12d+2\delta=0.000602$, mientras que $2a/3=0.001333\ldots$ y $c-a-\alpha=0.00198$. Basta por ejemplo $\epsilon=10^{-4}$. Se obtiene (5).

Tomando esperanza y usando (6), el precio adicional es $\lesssim q_R\ell^{-5/6-(1/400-a)}$, con $1/400-a=0.0005>2\delta$. Esto prueba (7) bajo (6). No se necesita controlar la esperanza del módulo de cada interacción de grupos en (6). El ahorro que falta en esa etapa debe demostrarse en la media con signo.
