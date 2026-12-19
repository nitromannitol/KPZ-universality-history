# Revisión adversarial de [81] · Conteo y brechas del borde GUE

**13 de diciembre de 2026. Dictamen favorable a [81, (1)–(2)](81_conteo_y_brechas_gue.md).** Rehice la normalización, la serie con dos argumentos, la derivada mixta, los dos recortes del índice de Hermite y el paso a probabilidades. Valen uniformemente hasta $U=m^{2/3}$, incluso cuando el segundo recorte empieza a la izquierda del índice cero. La ley de partida es la de [31, §2.1](31_pisos_en_el_maximo.md) en tiempo uno. En §4 doy una prueba directa de la cola derecha que permite prescindir de la cita a [DOV, Teo. 2.5] en este capítulo. En §5 verifico el uso en la malla de tiempos. En §6 pruebo además que la cota cúbica de la primera línea de (1) tiene el orden correcto para la existencia de alguna pareja.

## 1. Densidad y cambio de coordenada

En la normalización de [76, §2](76_traslacion_de_la_hoja.md) el peso gaussiano en tiempo uno es $\exp(-\sum x_i^2/2)$. Esto corresponde a diagonales de varianza uno y a componentes real e imaginaria de varianza $1/2$ fuera de la diagonal. Con los polinomios mónicos para la gaussiana estándar,
$$
 h_n(x)=(2\pi)^{-1/4}(n!)^{-1/2}e^{-x^2/4}\operatorname{He}_n(x)
$$
son ortonormales en $dx$ y su determinante da el Vandermonde por los factores de peso y normalización. Al simetrizar la ley de los $m$ valores, la densidad es $\det[h_{i-1}(x_j)]^2/m!$. El factor $m!$ se verifica expandiendo ambos determinantes e integrando por ortonormalidad.

Las intensidades factoriales se obtienen con el núcleo $K(x,y)=\sum_{n<m}h_n(x)h_n(y)$. En efecto integrar una variable en el determinante de orden $r$ de $K$ multiplica el determinante restante por $m-r+1$, como en [76, §2]. En la coordenada $x(v)=2\sqrt m+m^{-1/6}v$ el jacobiano por cada variable es $m^{-1/6}$. Por tanto
$$
 \rho_r(v_1,\ldots,v_r)=
       \det[\langle H(v_i),H(v_j)\rangle]_{i,j\le r},\qquad
 H(v)=m^{-1/12}(h_n(x(v)))_{n<m}.
$$
La integral de $\rho_r$ cuenta listas ordenadas de $r$ puntos distintos. Para la pareja pedida se puede integrar sólo en $v>w$ porque los valores propios están enumerados de mayor a menor.

## 2. Serie, derivadas y brecha pequeña

Escribo $\mathrm i^2=-1$ y $G,G'$ para dos gaussianas estándar independientes. La identidad $\operatorname{He}_n(x)=\mathbb E(x+\mathrm iG)^n$ da la serie de [81, §2] como
$$
 (2\pi)^{-1/2} e^{-(x^2+y^2)/4}
       \mathbb E\exp\big(r(x+\mathrm iG)(y+\mathrm iG')\big).
$$
En la integral, la matriz de la forma cuadrática gaussiana tiene diagonal uno y entradas cruzadas $r$. El término lineal es $\mathrm i r(y,x)$. La integral añade a $rxy$ el exponente $-r^2(y^2+x^2-2rxy)/(2(1-r^2))$ y el factor $(1-r^2)^{-1/2}$. Esto da exactamente $G_l(x,y)$ para $r=e^{-l}$. En cada compacto la serie absoluta y las derivadas de orden fijo están dominadas tras la suma por un polinomio en $|G|,|G'|$ por $C\exp(r(G^2+(G')^2)/2)$. Se usa $2|x+\mathrm iG||y+\mathrm iG'|\le x^2+y^2+G^2+(G')^2$. Al derivar la serie de la exponencial los factores de grados se absorben desplazando el índice factorial. Basta integrabilidad para cada $r<1$ antes de estimar el resultado uniformemente en $m$.

Se deriva **una vez en cada variable antes de pasar a la diagonal**. En $x=y$ las dos derivadas parciales de primer orden de $\log G_l$ son $-x\tanh(l/2)/2$ y la mixta es $r/(1-r^2)=1/(2\sinh l)$. Luego
$$
 \sum_n e^{-ln}h_n'(x)^2
 =G_l(x,x)\left(\frac1{2\sinh l}+\frac{x^2}{4}\tanh^2(l/2)\right),
 \qquad
 G_l(x,x)=\frac{e^{-x^2\tanh(l/2)/2}}{\sqrt{2\pi(1-e^{-2l})}} .
$$

Para $|v|\le U$, $1\le U\le m^{2/3}$ se tiene $\sqrt m\le x(v)\le3\sqrt m$. Tomo $l=m^{-1/3}/U$. Las desigualdades $s-s^3/3\le\tanh s\le s$ para $s\ge0$ se siguen por derivación. Por ello
$$
 ml-\tfrac12 x^2\tanh(l/2)
 \le l(m-x^2/4)+x^2 l^3/48
 \le 1+9/(48U^3).
$$
También $l^2x^2\le9/l$ por $ml^3=U^{-3}$. Para los índices $n<m$ se quitan los pesos por el factor $e^{ml}$. Como $H'(v)=m^{-1/4}(h_n'(x(v)))_{n<m}$, resulta
$$
 |H(v)|^2\le C m^{-1/6}l^{-1/2}=C\sqrt U,\qquad
 |H'(v)|^2\le C m^{-1/2}l^{-3/2}=C U^{3/2}.
$$
Para el determinante de dos vectores se puede sustituir $H(w)$ por $H(w)-H(v)$. Así $\rho_2(v,w)\le |H(v)|^2|H(w)-H(v)|^2\le C U^2|v-w|^2$. Integrar sobre $v\in[-U,U]$, $w\in[\max(-U,v-\delta),v)$ cuesta a lo sumo $C U^2(2U)\delta^3/3$. La probabilidad queda acotada por esa esperanza sin un factor adicional según la cantidad de índices.

## 3. Recorte por ambos lados y número suficiente de puntos

Sea $2A\le u\le m^{2/3}$, $x=2\sqrt m-u m^{-1/6}$, $l=A/(u m^{1/3})$ y $D=m-x^2/4$. Entonces
$$
 D=u m^{1/3}\big(1-u/(4m^{2/3})\big),\qquad
 3A/4\le lD\le A,\qquad l\le1/2,\quad ml^3\le1/8.
$$
Los sumandos en la diagonal son no negativos. Para $n\ge m$ se usa $e^{-ln}\le e^{-lm/2}e^{-ln/2}$. Dividiendo por $G_l(x,x)$ se obtiene la cota de fracción
$$
 \sqrt{1+e^{-l}}\,
 \exp\!\big(-lm/2+\tfrac12 x^2(\tanh(l/2)-\tanh(l/4))\big)
 \le\sqrt2 e^{-lD/2}\le\sqrt2 e^{-3A/8}.
$$
Para $0\le n<m-B/l$ se usa $e^{-ln}\le e^{lm-B}e^{-2ln}$. El prefactor en $G_{2l}/G_l$ es $(1+e^{-2l})^{-1/2}\le1$. La fracción correspondiente es a lo sumo
$$
 \exp\!\big(lm-B-\tfrac12 x^2(\tanh l-\tanh(l/2))\big)
 \le \exp(lD-B+x^2l^3/6)\le \exp(A-B+1/12).
$$
Aquí $x^2\le4m$. El corte inferior admite un extremo real y la suma baja puede ser vacía. Basta elegir $A$ y después $B$ para que las dos fracciones sumen menos de $1/2$, por ejemplo $A=8,B=12$ para esta prueba escalar.

En los índices restantes $e^{ln}\ge e^{lm-B}$, incluso si $m-B/l<0$. Se obtiene
$$
 K(x,x)\ge\tfrac12e^{lm-B}G_l(x,x)
       \ge\frac{e^{3A/4-B}}{2\sqrt{4\pi l}}.
$$
Multiplicar por $m^{-1/6}$ da $\rho_1(-u)\ge c\sqrt u$. La integración sobre $[-U,-U/2]$ da una esperanza $\ge c_1U^{3/2}$ para $U\ge4A$. La misma cota vale en $[-U,\infty)$ por inclusión.

Sea $N$ la cuenta en cualquiera de esos dos conjuntos. La matriz $M$ de los productos escalares de las $h_i$ restringidas al conjunto en coordenada original cumple $0\le M\le I$, pues restringir la integral del cuadrado de una combinación lineal disminuye su norma. Al expandir los dos determinantes de §1 con peso $e^{-1}$ en el conjunto y uno fuera, cada integral de un producto de dos funciones da la entrada de $I-(1-e^{-1})M$. La suma sobre una de las dos permutaciones cancela el $m!$. En consecuencia
$$
 \mathbb E e^{-N}
   =\det(I-(1-e^{-1})M)
   \le e^{-(1-e^{-1})\operatorname{tr}M},
 \qquad \operatorname{tr}M=\mathbb E N.
$$
Si $2c_2\le(1-e^{-1})c_1$, Markov sobre $e^{-N}$ da
$\Pr(N<c_2 U^{3/2})\le e^{-c_2 U^{3/2}}$.
Para $N$ en el semieje y $k=\lfloor cU^{3/2}\rfloor$ el evento $\{Z_k<-U\}$ equivale exactamente a $N<k$. Se toma $c\le\min(c_2,1)$ y se aumenta el umbral absoluto de $U$ al final para asegurar $1\le k\le m$.

## 4. Cola derecha por la misma serie

Para $1\le U\le m^{2/3}$ tomo ahora $l=\sqrt U\,m^{-1/3}\le1$ y $x_+=2\sqrt m+U m^{-1/6}\le3\sqrt m$. Por el cálculo de §2,
$$
 ml-\tfrac12 x_+^2\tanh(l/2)
 \le -lU m^{1/3}+9ml^3/48
 =-\tfrac{13}{16}U^{3/2}.
$$
Para integrar en $x\ge x_+$ mantengo la gaussiana exacta de $G_l$, con $\tanh(l/2)\ge c l$. Así
$$
 \Pr(Z_1>U)\le \int_{x_+}^\infty K(x,x)\,dx
 \le \frac{C l^{-1/2}}{l x_+}\exp(-13U^{3/2}/16)
 \le C U^{-3/4}\exp(-13U^{3/2}/16).
$$
Esto verifica la última cola de [81, (1)] directamente desde la densidad finita. Al unificar las constantes se disminuye $c$ tanto para la cola como para el índice y se aumenta $C$ para la cota y el umbral. La primera parte de (1) se aplica a todas las parejas de los primeros $k$ valores cuando $Z_1\le U$ y $Z_k\ge-U$. Se paga la probabilidad del complemento por suma, sin condicionar en la posición de esas líneas.

## 5. Alcance temporal

La ley de [81] vale en cada tiempo **determinista** para las coordenadas estacionarias $j^{1/6}(W_i^{(j)}(s)/\sqrt s-2\sqrt j)$ por escalamiento. Para [82, (6) y (8)](82_variacion_hoja_browniana.md) comprobé su uso con $j=m,M$, $M\ge m$, $U=m^{6p}$, $\delta=m^{-80p}$ y $h=\delta^{5/2}$. Se tiene $k+1\le m^{4p}\le\lfloor c(U/2)^{3/2}\rfloor$ eventualmente, $U\le j^{2/3}$ y $9\delta\le1$. Con el control de módulo de [82, (6)], una brecha de las líneas $A^{(j)}$ de tamaño $\le4\delta$ da una de las $X^{(j)}$ de tamaño $\le8\delta$ por $\sqrt{\theta_j}\ge1/2$, y en la malla una de tamaño $\le9\delta$ con ambos valores en $[-U,U]$. Se usa (1) en cada tiempo de la malla determinista sin imponer el módulo al calcular su ley. El costo de la unión es $O((m^p/h)U^3\delta^3)=O(m^{-21p})$ sin multiplicar por $k$. Esta verificación se limita al uso de [81].

## 6. Comprobación adicional del orden cúbico

La introducción menciona el orden cúbico. El enunciado y la prueba de [81] sólo precisan una mayoración. Para el evento existencial $E_{U,\delta}$ de su primera línea resulta además
$$
 \Pr(E_{U,\delta})\asymp\min(1,U^3\delta^3)
                    \qquad(C\le U\le m^{2/3},\ 0<\delta\le1).
 \tag{R}
$$
Doy la prueba de la minoración para distinguir la existencia de alguna pareja de una afirmación sobre cada pareja prefijada. En esta sección se pueden aumentar las constantes $A,B$ de §3 y el umbral absoluto de $U$.

### 6.1. Recorte para dos puntos próximos

Tomo $U/2\le u\le U$, $0<s\le 1/U$, $x=2\sqrt m-u m^{-1/6}$, $y=2\sqrt m+(-u+s)m^{-1/6}$, $\epsilon=y-x=m^{-1/6}s$ y $l=A/(u m^{1/3})$ con $U\ge4A$. Así $\epsilon^2/l=us^2/A\le1$. Uso los vectores columna y matrices
$$
 V_n=\begin{pmatrix}
 h_n(x)\\
 \sqrt l\,(h_n(y)-h_n(x))/\epsilon
 \end{pmatrix},
 \qquad S_t=\sum_{n\ge0}e^{-tn} V_nV_n^{\mathsf T}
                   \quad(t=l/2,l,2l).
$$
La escala $\sqrt l$ se mantiene idéntica en las tres sumas. Para $x\le z\le y$ se tiene $z>0$, $z^2l^3\le4ml^3\le1/2$ y $G_t(z,z)\le G_t(x,x)$. Por la fórmula de las derivadas de §2,
$$
 \sum_n e^{-tn}h_n'(z)^2\le C l^{-1}G_t(x,x).
$$
Cauchy–Schwarz aplicado a cada diferencia integrada en $[x,y]$ da $\operatorname{tr} S_t\le C G_t(x,x)$. La constante es absoluta.

La identidad de dos argumentos de §2 da
$$
 \frac{G_l(x,y)^2}{G_l(x,x)G_l(y,y)}
    =\exp\big(-\epsilon^2/(2\sinh l)\big),
 \qquad
 \det S_l=\frac l{\epsilon^2} G_l(x,x)G_l(y,y)
                   \big(1-e^{-\epsilon^2/(2\sinh l)}\big).
$$
El cociente $G_l(y,y)/G_l(x,x)$ está separado de cero porque $l(y^2-x^2)\le 2xl^{3/2}+l^2\le C$. Como $\epsilon^2/l\le1$, se sigue $\det S_l\ge c G_l(x,x)^2$. La cota de traza da $S_l\ge c' G_l(x,x) I_2$ en orden de formas cuadráticas.

Las contribuciones a $S_l$ de los índices altos y bajos se mayoran en ese mismo orden por $e^{-lm/2}S_{l/2}$ y $e^{lm-B}S_{2l}$. Sus normas suman a lo sumo
$$
 C G_l(x,x)\big(e^{-3A/8}+e^{A-B+1/12}\big)
$$
por las trazas y los cocientes de §3. Fijo $A$ y después $B$ para que este costo sea $\le c'G_l(x,x)/2$. Quitando los pesos en el centro como en §3,
$$
 \sum_{0\le n<m} V_nV_n^{\mathsf T}
       \ge (c'/2)e^{lm-B}G_l(x,x) I_2
       \ge c''l^{-1/2} I_2 .
$$
Al deshacer la diferencia escalada en el determinante y volver al borde se obtiene
$$
 \rho_2(-u,-u+s)
 =m^{-1/3}\frac{\epsilon^2}{l}
        \det\left(\sum_{0\le n<m}V_nV_n^{\mathsf T}\right)
 \ge c m^{-1/3}\frac{\epsilon^2}{l^2}
 \ge c_3 U^2 s^2 .
$$
La última constante absorbe $A^{-2}$ porque $A$ ya está fijado.

### 6.2. Segundo momento de la cantidad de parejas

Sea $d=\min(\delta,1/U)$ y cuéntense en $Q$ las parejas de valores $v<w$ con $v\in[-U,-U/2]$ y $0<w-v\le d$. Todos pertenecen a la ventana. Por §2 y §6.1 se tiene $\mathbb E Q\asymp U^3d^3\le C$. En $Q^2$, las parejas coincidentes aportan $\mathbb E Q$. Las que no comparten vértice aportan a lo sumo $(\mathbb E Q)^2$, pues un determinante de Gram de cuatro vectores es a lo sumo el producto de los de sus dos pares por proyección ortogonal. Para dos parejas que comparten un punto se usa la misma desigualdad en la forma
$$
 \rho_3(v,w,z)\le\rho_2(v,w)\rho_1(z).
$$
El tercer punto está en un intervalo de radio $d$ alrededor de $v$ o de $w$ y en $[-U,U]$. Por (2) su integral adicional cuesta $C d\sqrt U$, incluyendo el número acotado de orientaciones. Resulta
$$
 \mathbb E Q^2\le (1+C d\sqrt U)\mathbb E Q+(\mathbb E Q)^2
 \le C'\mathbb E Q .
$$
Por Cauchy–Schwarz, $\Pr(E_{U,\delta})\ge\Pr(Q>0)\ge(\mathbb E Q)^2/\mathbb E Q^2\ge c U^3d^3$. Esto prueba (R). Para índices fijos no adyacentes la minoración cúbica puede fallar. Por ejemplo, que $Z_1,Z_3$ estén en la ventana a distancia $\le\delta$ obliga a encerrar tres puntos en esa distancia. A tamaño fijo sus tres diferencias al cuadrado en la densidad conjunta cuestan $O(\delta^6)$ y las dos integraciones relativas $O(\delta^2)$, con el resto integrable por el peso gaussiano. Por eso la lectura precisa del orden cúbico corresponde al evento de [81, (1)].

Se revisó [81] en la versión con prefijo SHA-256 59a9791ca08a.
