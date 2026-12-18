# Revisión adversarial de [173] · Ventana crítica

**13 de diciembre de 2026. Dictamen favorable.** Verifiqué [173](173_ventana_critica_para_las_leyes_empiricas.md), versión b0384c97ed02, con [165, §§1 y 4], [166, §§1 y 3–5], [172, §§1 y 4] y [65, (2)–(3)]. Encuentro justificados el límite conjunto en ambos regímenes, la necesidad para cada marginal y la cota inferior de cola. Se usan los datos de [171, §1] y [172, §1] con $T$, origen común e intervalo deterministas. Aquí se permite todo $1\le L\le 2K-j+1$. Conviene explicitar que no se imponen los umbrales $Q\ge1$ o $Q_f\ge1$ de las estimaciones con tasa.

## 1. La altura y el campo pertenecen al mismo límite

Se tiene $n^a\le j\le k\le 2K\le2n^b$ y $\ell_k'=T/k\ge n^{1-b}/2$. Por tanto cualquier grado fijo $\nu>\max(1,b/(1-b))$ cubre todas las observaciones para $n$ grande. Sea $o=(0,0;0,1)$. En las unidades exactas de [165, §1] con tamaño $k$, el segundo extremo de $z_k$ en [173, §2] está en la fila relativa $k-1$ y su tiempo relativo es
$$
 T(1-1/k)+w_k(T)/(2k^{2/3})=T.
$$
Se incluyen así las $k$ columnas desde la de origen. Con $\lambda=T/k$, el centro de [59, (1)] es
$$
 (k-1)g(\lambda)+\lambda b_\lambda
      =kg(\lambda)-c_\lambda .
$$
Por tanto se **resta** $c_\lambda/s_k(T)=O(k^{-1/3})$ a la evaluación de OSBD por [57, (2)]. La identidad se usa en el evento de finitud. El perfil y las perturbaciones del punto se pueden ensayar aparte de los usados en el campo. Las comparaciones de [165, (3)] y [166, (5)] se cumplen para todos ellos y también para las visitas en el mismo acoplamiento. Esto cubre una selección medible del tipo de campo y de los perfiles según los relojes.

## 2. Ventana crítica y ventana menor

Si $D$ está acotado basta una observación principal de tamaño $j$ en [166, §3]. Con los orígenes coincidentes y tiempo físico común, [165, (1)] da
$$
 r=k/j,\quad |r-1|\le D j^{-1/3},\qquad
 d_{jk}=e_{jk}=0,\qquad
 v_k=\frac{k(T/k-T/j)}{2(T/j)j^{2/3}}
     =-\frac{k-j}{2j^{2/3}} .
$$
En particular $|v_k|\le D/2$ y basta un único $C_0$ para todos los índices. Se puede tomar $R=j^{\rho_1/2}$ en [166, §3]. La cantidad de observaciones secundarias no está restringida por $R$, por lo que no hay que multiplicar el fallo de (5) por $L$.

Sea $V_v=\mathcal U_{1,0,0,v}$. Por [166, (1)],
$$
 (V_v H)(o)=H(0,0;v,1)+v^2 .
$$
El signo de $v$ es negativo al aumentar $k$ y la corrección cuadrática es positiva. La imagen de la punta final de $z_k$ por $\psi$ tiene posición $r^{2/3}/(2k^{2/3})+v_k(1-1/k)$ y tiempo $r(1-1/k)$. Sus diferencias con $v_k,1$ son uniformemente $o(1)$, y el término lineal de [166, (1)] tiende a cero.

La desintegración de [165, §4] permite tomar un paisaje común a toda la sucesión, conservando en cada índice una sola realización para las observaciones de ese índice. Es suficiente para la convergencia en distribución de las medidas aleatorias. En cada compacto fijo las imágenes de los vértices vecinos quedan en un compacto ampliado con separación temporal positiva. Esto persiste al evaluar el campo nominal en posiciones multiplicadas por $\tau_k/w_k(T)=1+o(1)$ y reescalar los valores por $s_k(T)/\sigma_k=1+o(1)$, con equivalencias uniformes y centros ajustados. El cambio es exacto antes de interpolar. Por continuidad uniforme del paisaje, convexidad de la interpolación y (5) de [166], el error máximo sobre la muestra respecto de
$$
 H(v_k)=\big((V_{v_k}\mathcal L)(o),V_{v_k}\mathcal L\big)
$$
tiende a cero en probabilidad en la métrica producto, truncando la suma de [172, §4] para tratar sólo finitos compactos. Los ceros de sustitución en vértices inválidos no intervienen en el acierto sobre esos compactos.

Casi seguramente $v\mapsto H(v)$ es continua en esa métrica. En el subintervalo de longitud $1/L$ con extremo izquierdo $i/L$, $0\le i<L$, vale
$$
 |v_{j+i}+du/2|\le |D-d|/2+d/(2L).
$$
El lado derecho tiende a cero incluso para $d=0$ y $L$ acotado. El emparejamiento da convergencia en distancia acotada de Lipschitz a la integral de [173, (1)] en este acoplamiento. La integral es medible por continuidad conjunta en el paisaje y el parámetro, o por aproximación con sumas finitas.

## 3. Cola de Tracy–Widom y necesidad del umbral

Por [65, (2)–(3)], $A=\operatorname{Ai}$ decae a la derecha y es una solución real no trivial de $A''=xA$. Un cero en $x\ge1$ con derivada positiva obligaría a que la solución fuese positiva y creciente a su derecha por convexidad. Se excluye de igual forma la derivada negativa y la derivada nula daría la solución nula. Podemos escoger signo positivo en ese semieje. Para $u(x)=e^{-x^{3/2}}$ se tiene
$$
 u''-xu=\left(\tfrac54 x-\tfrac34 x^{-1/2}\right)u>0
 \qquad(x\ge1).
$$
Entonces $w=A-A(1)u/u(1)$ satisface $w''-xw\le0$. Si fuese negativa en algún punto alcanzaría un mínimo negativo interior pues $w(1)=0$ y $w(\infty)=0$, contradicción.

Para $B_y$ de núcleo $A(y+x+z)$ en el semieje positivo se tiene $K_\infty(y)=B_y^2$ y
$$
 t_y=\operatorname{tr} K_\infty(y)=\|B_y\|_{\rm HS}^2
     =\int_0^\infty t A(y+t)^2\,dt .
$$
Por [65, (3)] vale $t_y\le Ce^{-y}$. Integrando sobre $1\le t\le2$ y usando $w\ge0$ se obtiene $t_y\ge c e^{-2(y+2)^{3/2}}$. Para $y$ grande los autovalores del cuadrado son no negativos y suman $t_y<1$. Así
$$
 1-F_2(y)\ge1-e^{-t_y}\ge t_y/2.
$$
Esto prueba [173, (2)], ajustando constantes por monotonía en el intervalo inicial.

Para la necesidad en [173] basta que $t_y>0$ para todo $y$ grande, lo cual ya garantiza soporte no acotado de $\pi$. La tasa exponencial es un resultado adicional válido. La proyección puntual de (1) está soportada en la imagen compacta del intervalo por la primera coordenada de $H(-du/2)$. La evaluación en $o$ de la proyección sobre campos produce exactamente esa misma medida. Ambas proyecciones difieren por tanto casi seguramente de sus leyes objetivo. Además, para cada $v$ fijo, $V_v\mathcal L$ tiene ley del paisaje por [166, §4], tomando tamaños secundarios enteros con $k=j-2v j^{2/3}+O(1)$ a tiempo común. Por integración la esperanza de (1) es la ley del par objetivo, lo que excluye también que alguna de las marginales sea determinista con otra ley. Si $D$ no diverge, se puede extraer una subsucesión con límite finito para $D$. El límite en distribución de esa subsucesión impide la convergencia en probabilidad a la correspondiente ley determinista.

## 4. Separación y convergencia en probabilidad

Como $j\le k,k'\le2j$, en ambas orientaciones se tiene
$$
 D_{kk'}\ge |v_{kk'}|\ge 2^{-5/3}|k-k'|/j^{2/3}.
$$
Para toda sucesión determinista con $|k-k'|\ge\sqrt D\,j^{2/3}$ y $D\to\infty$ se aplica [165, §4] a dos observaciones. Por el cálculo de §1 y la interpolación en compactos se obtienen dos pares límite independientes, con **un mismo paisaje dentro de cada par**. Este paso sigue siendo válido cuando las selecciones de perfiles y perturbaciones usan información común, por la simultaneidad de la comparación.

Para una prueba real continua y acotada $f$, las esperanzas de los productos centrados en $c_f$ tienden uniformemente a cero sobre esos pares. De fallar se extraería una sucesión determinista de expectativas infractoras. Esta uniformidad se usa sólo después de tomar esperanza. La proporción de los demás pares ordenados es a lo sumo
$$
 \frac{2\sqrt D\, j^{2/3}+1}{L}
      =2D^{-1/2}+L^{-1}.
$$
En ellos basta $4\|f\|_\infty^2$ como cota del producto. Se sigue la convergencia en segundo momento anunciada sin un acoplamiento de $L$ paisajes independientes.

En el producto polaco sirve la construcción de [172, §4] con una base numerable de rectángulos. Se aproxima cada indicador de rectángulo abierto básico por el mínimo de los dos aproximantes de sus factores y se toman máximos finitos. La extracción diagonal casi segura para estas pruebas y el criterio de abiertos dan la convergencia en probabilidad de las medidas. Para la marginal puntual la continuidad de $F_2$ permite la malla finita de cuantiles y la monotonía da el control uniforme de las distribuciones acumuladas. La convergencia de Kolmogorov así obtenida es la del régimen divergente. En la ventana crítica se ha usado la topología débil de las medidas.
