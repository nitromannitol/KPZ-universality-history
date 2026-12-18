# Resta de pesos en un nodo alejado de la lectura

**15 de diciembre de 2026. Objetivo A.** El precio del grupo retirado se puede contar en la cuarta potencia de la malla y en el término de vecino. Se requiere un cambio de variable adicional cuando el nodo que detecta el grupo retirado sólo figura en una suma de productos de pesos.

## 1. Mejora de la malla

Tomamos las hipótesis de [389, §1], incluidas la raíz determinista de [367], la ley ordinaria y las elecciones de [368, §§1–2]. Admitimos también la extensión de sus márgenes inferiores para $H\le\ell$ verificada en [405, §3] con $H\ge\ell^{63/100}$, $m\ge\ell^{12/25}$ y $m^3/H\ge c_*\ell^{1/2}$. Escribimos
$$
 \begin{gathered}
   I=A^+\setminus A^-,\quad |I|=R\le\min(\ell,H),\quad
    q_h=h/\ell,\quad Q_H=\min(1,q_H),\quad s_h=\sqrt\ell h^{1/3},\\
    T_d=b s_H/d^2\le1,\qquad \theta=b_0/b,\qquad L_H=b^2 Q_H^2/s_m .
 \end{gathered}
$$
Los dos desplazamientos izquierdos $g^\pm$ usan el mismo cargo $a$ y el tope $b$. En $H\le\ell$ los cargos son cero y $b_0=b$. En $H>\ell$ se usa $b_0=\lceil\ell^\xi\rceil$ hasta un factor absoluto, con $0<\xi<1/100$. En toda la nota, los parámetros de la malla y de la selección son comunes a los dos cálculos.

En [389, (1)], para cada entero $n\ge2$ y $\epsilon>0$ fijos, se puede sustituir el precio
$$
           \theta L_H\{(d/s_m)^4+b/d+T_d^n\}
$$
por
$$
 \boxed{\displaystyle
             \theta L_H\left\{\frac{q_R}{Q_H}
                   \big((d/s_m)^4+b/d\big)+T_d^n\right\},}            \tag{1}
$$
con la misma convención de factores $C_{\epsilon,n}\ell^\epsilon$. El cambio es compatible con los ajustes de duración y de soporte de [405, §3] cuando se usan en sus rangos. También se tiene directamente
$$
 \boxed{\displaystyle
   \mathbb E|\delta(A^+,J)-\delta(A^-,J)|
                 \le C_\epsilon\ell^\epsilon
                                   \theta L_H q_R/Q_H.}             \tag{2}
$$
No afirmamos (1) para la media del módulo.

## 2. Un cambio cerca de cualquier corte relevante

Sea $\mathcal D$ el suceso de que exista un punto $t$ en el corredor de la malla de [126, §2] a distancia a lo sumo $4d^2$ de un corte relevante, con $g^+(t)\ne g^-(t)$. Se admiten los dos lados en las marcas. Se elige el prefactor del corredor de [126] de modo que todos los cortes relevantes estén en su mitad central salvo fallo de potencia arbitraria. Los nodos a distancia $\le4d^2$ de ellos quedan dentro pues $d^2\ll w_M$. Sea $\mathcal Z$ el suceso de esa nota de un nodo malo cuyo intervalo contiene un corte relevante. Usamos $\mathcal E$ de la misma nota, y si $H\le\ell$ pedimos además $Z_R$ de [136, §3], que se refiere a $J$ en la cara derecha. Abreviemos por $\mathcal F$ esta intersección si $H\le\ell$ y por $\mathcal F=\mathcal E$ en otro caso. Escribimos $\mathcal Z_1=\mathcal Z$ y $\mathcal Z_0$ para el suceso seguro.

En la notación de la presente nota,
$$
       \Pr(\mathcal D,\mathcal Z_\iota,\mathcal F)
         \le C_\epsilon\ell^\epsilon\frac b{s_m}\,
                              q_R Q_H (d/s_m)^{4\iota}.              \tag{3}
$$
En efecto [408, (1)] se cumple para algún $\eta>0$ pequeño pues $m\le R\le\ell$, $b\le C\ell^{1/5+\xi}$ y los pasos tienen márgenes de potencia. En $H>\ell$ no pedimos $J$ en [408]. En $H\le\ell$, $Z_R$ implica $\mathcal R$ de allí ya que un óptimo que visitara todas las filas de $J$ anularía el desplazamiento derecho en ese corte. El nodo malo con corte relevante implica $\mathcal P(Kd)$ de [408] por [126, (5)] y [130, §6]. Aquí y en lo que sigue se trabaja salvo fallo de potencia arbitraria en la raíz, con $K$ polilogarítmico de grado fijo.

El punto $t$ de $\mathcal D$ satisface $C_f(t)+F_f(t)\ge L-Kd$ por el módulo de [07, (MC3)] en las dos caras y cancelación de pendientes, como en [136, §4]. Los óptimos con exigencias de $A^-$ hasta ese punto tienen déficit a lo sumo $\ell^{9/20}$ respecto de $C_f(t)$ por [138, (1)] como en [389, §2], usando $H\le\ell^{7/5}$. Se usa la regularidad simultánea en todo el corredor. Completamos uno por el sufijo libre, obteniendo déficit $\le K'd$. Por igualdad de cargos y desigualdad de desplazamientos este óptimo debe omitir una fila $i$ de $I$. En la banda de $9r$ filas de [408] centrada en $i$ su duración es $9r\lambda+O(K''w_r)$ por [08, (2)] con $s_r\asymp d$. El déficit local es a lo sumo $\ell^\zeta$ para cualquier $\zeta>0$ prefijado, pues el óptimo podría exigir ahí todas las visitas a precio $\le\ell^\zeta$ entre sus propios cortes. Esto se sigue de [138, (1)] a la pendiente local con pérdida $<\zeta$ y $9r\le\ell$. La sustitución respeta las demás exigencias aunque la banda interseque $A^-$. Se tiene entonces $\mathcal D_I(K'd)$ de [408]. Tomando las pérdidas adecuadas en [408, (2)] obtenemos (3). El argumento de (3) no requiere que el punto del cambio esté en el intervalo del nodo malo.

Recordemos dos propiedades de [373, §§4–5], [379, §3] y [389, §4]. En todo el corredor, $|g^+-g^-|\le C b_0$ y las modificaciones de ambos signos se pueden acoplar por intervalos por listas anidadas. Para una misma sublista de nodos desplazados en ambos signos se obtienen así perfiles que distan a lo sumo $C b_0$. Si en una celda de malla coinciden ambas instrucciones en sus dos puntas, los perfiles se pueden tomar iguales dentro de esa celda con sus dos lados. Esto vale para cualquier sublista por [125, §2], incluyendo un segmento inicial seguido de un nodo aislado. La diferencia de las lecturas $\Phi$ en [126, §2] se paga por la distancia uniforme, que basta medir en cortes relevantes. Toda diferencia de dos lecturas sobre perturbaciones de módulo $\le b$ exige $\mathcal F$, por [126, §2] y [136, §3]. En particular la identidad de [126, (4)] para los dos grupos con la misma derecha implica (2) por (3) con $\iota=0$. Los errores de comparación en excepciones se pagan por los momentos del total de marcas, con la convención de [117].

## 3. Lecturas y pesos que cambian en el vecino

Seguimos la expansión de [156, §§2–4] con ambos signos, tildes para la selección de las sumas y letras $\Psi_j^\pm,\Delta_j^\pm,\beta_j,W_j^\pm$ como en [373, §4] y [156]. El índice $j$ corresponde al nodo $x_j$. Denotamos su intervalo por $I_j=[x_{j-1},x_{j+1}]$, diferente del conjunto de filas $I$. En todas las selecciones de un signo podemos usar los otros datos del signo opuesto en las distribuciones condicionales de [125, §3] en cuanto sean invariantes en el tubo correspondiente. Ambas reglas de desplazamiento en los nodos son funciones de déficits a tope $B$ y las dos son invariantes allí por [124, (3)]. Los indicadores $\beta_j$ son los mismos. Se cuenta con las cotas simultáneas
$$
 \begin{aligned}
    |\widetilde S_r^\pm(D)|&\le C_{\alpha,n}\ell^\alpha T_d^r,
             & 0\le r\le n,\\
    |W_j^\pm|&\le K b/d, &
        |W_j^+-W_j^-|&\le K b_0/d
 \end{aligned}                                                       \tag{4}
$$
para cada intervalo de índices $D$, con los filtros de [156, §2], por [156, (2)] y [379, §3]. Para la última cota basta [125, (3)] y las cotas sobre los cocientes binomiales de [373, §4], en la regularidad de amplitudes. Si $H\le\ell$ se usan las cotas de cada signo con $b_0=b$. El exponente $\alpha>0$ se puede hacer arbitrariamente pequeño.

La comparación inicial entre $\Phi(C_f-g^\pm)$ y las lecturas con todos los nodos cambiados, al restar signos, cuesta $C b_0$ en el suceso $\mathcal F\cap\mathcal Z$ y cero fuera de él por [126, §3] y el acoplamiento de §2. Si falta $\mathcal D$ coinciden además los dos desplazamientos en los cortes relevantes y en las dos puntas de los intervalos de malla que los contienen, de modo que el error de la resta es cero. Con (3) resulta la contribución de cuarta potencia en (1).

Quedan dos clases de productos de [156, (5)–(6)] a los que se quiere aplicar (3). Para abreviar escribimos
$$
 \begin{array}{c|c|c|c|c}
   \text{clase}& D_k& V_k^\pm&\iota& a_*\\ \hline
   \text{malo}&[k+2,N]&1-\beta_k&1&1\\
   \text{vecino}&[k+3,N]&W_{k+1}^\pm&0& b/d
 \end{array}
$$
con $N$ el último nodo interior y $k<N$ en la clase de vecino. Se entiende suma de orden cero igual a uno. Debemos acotar las diferencias en las medias de
$$
              \sum_k S_r^\pm(D_k)V_k^\pm\Delta_k^\pm,
                             \qquad 0\le r<n .
$$
Por [156, (4)] para cada signo podemos usar en ellas la combinación de sumas seleccionadas con los mismos filtros por índice en ambos signos. Mostraremos que la diferencia de medias tiene módulo
$$
       \le C_{\epsilon,n}\ell^\epsilon
                  \theta L_H(q_R/Q_H)(d/s_m)^{4\iota}a_* .          \tag{5}
$$

Ponemos primero la suma seleccionada del signo $+$ en los dos términos. La diferencia de $V_k^\pm\Delta_k^\pm$ cuesta $K b_0a_*$ por (4) y el acoplamiento. Para ser distinta de cero se requiere $\mathcal F$, un corte relevante en $I_k$, y en la clase de malo también $\mathcal Z$. Se requiere asimismo $\mathcal D$. En efecto, sin ella las instrucciones en todas las celdas con cortes relevantes coinciden al comparar los dos signos en los segmentos hasta $k-1$ y hasta $k$. También $W_{k+1}^+=W_{k+1}^-$ si $I_k$ contiene un corte relevante, por igualdad de los desplazamientos en $x_{k+1}$. Hay a lo sumo $\ell^\alpha$ índices con tales cortes por [119, (3)] salvo fallo arbitrario. Con (3), (4) y $T_d\le1$ se obtiene (5) para esta parte, ya que
$$
         b_0\,\frac b{s_m}q_R Q_H
                         =\theta L_H(q_R/Q_H).
$$

## 4. Un cambio adicional en el índice del peso distinto

La parte restante es nula para $r=0$. Para $r\ge1$ lleva $V_k^-\Delta_k^-$ con la diferencia de sumas seleccionadas. En el término de cada partición y de su inclusión y exclusión, llamemos $e_i$ al producto del indicador de selección y los filtros de admisibilidad por índice, puestos en cero en los índices no admitidos. Para un intervalo $D$ denotemos por $D_i^<$ y $D_i^>$ las partes con índices $\le i-2$ y $\ge i+2$, respectivamente. Telescopando en cada producto por el orden de los índices,
$$
 \begin{aligned}
    \widetilde S_r^+(D)-\widetilde S_r^-(D)
        =\sum_{i\in D}\sum_{h=0}^{r-1}
          \widetilde S_h^+(D_i^<)\,\widetilde S_{r-1-h}^-(D_i^>)
                    e_i (W_i^+-W_i^-).
 \end{aligned}                                                       \tag{6}
$$
Se usan exactamente los mismos filtros de la partición original en las dos sumas de orden inferior. Con $D=D_k$ todos esos pesos y filtros y $V_k^-$, en cada producto no nulo, son invariantes en el tubo bueno de $i$. En efecto las distancias son $\ge2$ a los otros pesos y a $k$, incluso a $k+1$ si el vecino es un factor. Los indicadores de la partición seleccionada usan divisiones que son exteriores a $I_i$ por admisibilidad. Es la justificación de [156, §3]. La selección de las sumas ya se hizo antes de (6).

Para $l=k-1,k$ denotemos por $\Psi_{l;i}^\pm$ la lectura media con el segmento inicial **de signo menos** hasta $l$ y el cambio de signo $\pm$ en el único nodo adicional $i$. En la esperanza con los multiplicadores de (6) y $V_k^-$, por [156, (3)] podemos hacer la sustitución
$$
   (W_i^+-W_i^-)\Delta_k^-
          \ \longmapsto\
        \beta_i\{(\Psi_{k-1;i}^--\Psi_{k-1;i}^+)
                       -(\Psi_{k;i}^--\Psi_{k;i}^+)\}.              \tag{7}
$$
En efecto en cada aplicación se usa el mismo segmento inicial en la lista de base y se desplaza $i$ según su propio peso, posible por [125, §3] pues ambos vectores son comunes en la fibra y $l\le i-2$. Los términos sin desplazamiento de $i$ se cancelan. Las sumas y los multiplicadores son polinómicos para orden fijo, lo que permite reunir los errores de potencia arbitraria. No se ha condicionado en que haya cambio o exista un corte relevante.

En la regularidad el módulo de la llave de (7) es $\le C b_0$ por el acoplamiento de §2. Si es no nulo, se tienen las condiciones siguientes.

* Hay un corte relevante en $I_i$ y los dos desplazamientos en $x_i$ son diferentes. De otro modo, para cada $l$ la comparación de signos en $i$ no cambia la lectura. Por tanto se exige $\mathcal D$ y también $\mathcal F$.
* Hay un corte relevante en $I_k$. De otro modo, para cada signo adicional se podrían acoplar idénticamente fuera de $I_k$ las modificaciones hasta $k-1$ y hasta $k$. En la clase de malo, si $V_k^-\ne0$, se tiene $\mathcal Z$ porque $\psi(a_k)=1$ en la regularidad.

Sólo se cuentan entonces $\le\ell^{2\alpha}$ parejas $k,i$ por [119, (3)]. El producto de las dos sumas de (6) cuesta $\le C_{\alpha,n}\ell^{2\alpha}T_d^{r-1}$ por (4), después de reunir los productos y antes de tomar módulos. Se usa $|V_k^-|\le K a_*$ y (3). Esto prueba (5) también para esta parte.

El término terminal de orden $n$ se sigue pagando por $\theta L_H T_d^n$ como en [368, §4] o [379, §3] según $H$, con los márgenes de [389, §4]. En la expansión [156, (6)] se están estimando sólo los dos errores indicados, además del cotejo inicial. Las medias de los productos de las sumas sin vecinos con $\Psi_0$ siguen intactas, en particular la separación entre duración y residuo y el momento en que se insertan los selectores. Por eso se mantienen las otras mejoras de [405, §3] en los rangos allí exigidos. Tomando $\alpha$ y las pérdidas de (3) suficientemente pequeñas en función de $\epsilon$ y usando los topes polinómicos en las excepciones concluimos (1). $\square$
