# Límite de la trayectoria de la segunda clase

## 1. Enunciado

En las condiciones de [entrada](perfil.md), $X$ es la etiqueta de (UnaUnidad) y
$$
                  Z_T(t)=\frac{X(Tt)-cTt}{N},\qquad c=v'(r_0).
$$
Para cada $0\le l\le A$, $B\ge1$ fijo y $T$ suficientemente grande, con $S=S_T$ de (EntradaUnidad), se pueden realizar conjuntamente $Z_T$ y la interfaz $\mathcal I_l$ de [empate](empate.md) de modo que para algún $\beta>0$
$$
    \boxed{\displaystyle
      \mathbb P\left\{\sup_{0\le t\le B}|Z_T(t)-\mathcal I_l(t)|
                            >S^{-\beta}\right\}\le C_{A,B} S^{-\beta}.}
 \tag{SegundaClase}
$$
La tasa es local uniforme en la pendiente. Se usa la trayectoria cruda, continua por la derecha. En el mismo acoplamiento la norma $L^p$ del error uniforme es $\le C_{p,A,B} S^{-\beta_p}$ para cada $p>0$ y algún $\beta_p>0$.

La interfaz límite tiene incrementos estacionarios como proceso, es centrada y
$$
     \mathbb P\{|\mathcal I_l(t)|>u t^{2/3}\}\le C_A e^{-d_A u^3}
          \qquad(t>0,\ l t^{1/3}\le A,\ u\ge1).
 \tag{ColaInterfaz}
$$
Cuando $l=0$ la ley es no gaussiana y
$$
  \mathbb E\, \mathcal I_0(s)\mathcal I_0(t)
         =\tfrac12\mathbb E\,\mathcal I_0(1)^2\,
                 (s^{4/3}+t^{4/3}-|s-t|^{4/3}).
 \tag{CovarianzaInterfaz}
$$
Se trata de una partícula en la ley $\mathcal D_{r_0}$ o $\mathcal D_I$, que incorpora el sesgo inicial por unidad. Para $l=0$ se parte ya de la ley límite microscópica de [límite](limite.md).

## 2. Lectura de los signos

Para $j=\lfloor cTt+Ny\rfloor$, ponemos
$$
       V_T(i,j)=H_i^{K-1}(0)+H_{0,Tt}(i,j),
$$
con $-\infty$ en fallo de acceso. Por [una unidad](una.md), al aumentar las alturas iniciales en uno exactamente para $i<0$, la altura final en $j$ aumenta en $\mathbf1_{\{X(Tt)>j\}}$. Como todos los valores finitos son enteros, resulta
$$
     Z_T(t)>y\quad\Longleftrightarrow\quad
       \sup_{i<0}V_T(i,j)\ \ge\ \sup_{i\ge0}V_T(i,j).
 \tag{SignoDiscreto}
$$
Se incluye por tanto en el evento el empate de los óptimos desde ambas zonas. En el paisaje $\mathcal I_l(t)>y$ equivale a $G_l(y,t)<0$.

Tomamos el acoplamiento de (EntradaUnidad) y, de forma independiente, (PaisajeConTasa) de [campo](../campo/campo.md) para la evolución futura. Podemos usar $S$ en la cota de campo reduciendo su constante en el exponente. Sea $Q=S^\zeta$ con $\zeta>0$ suficientemente pequeño. En cada tiempo determinista $1/Q\le t\le B$ y $|y|\le Q$ recortaremos los dos máximos de cada ley a $|x|\le Q^5$, con $x=i/N$ en la ley discreta.

En efecto (TechoRecta) y (PisoCaja) de [techos](../cuantitativo/techos.md) a escala $Tt$, o $t$ en el paisaje, con $D=C_B Q^2$, dan en unidades de altura $s$ de (EntradaUnidad) o unitarias del paisaje
$$
           P(x;y)\le C'_B Q^4-d_B Q^2 |x|,\qquad
           P(x_0;y)\ge-C'_B Q^4\quad(|x_0|\le 1/N).
$$
Se escribe $P$ para el precio centrado. Los argumentos en las unidades de la duración son $x/t^{2/3}, y/t^{2/3}$ con redondeo de salida de a lo sumo una fila en OSBD, y el precio se multiplica por $t^{1/3}$. Así el término positivo de salida es a lo sumo $C_B Q^{3+1/3}$ y el factor de penalización es proporcional a $Q^2 t^{-1/3}$. El piso incluye acceso, en particular desde $-1$ y $0$. El fallo es $\le C_B e^{-d_B Q^6}$, con las restricciones de duración satisfechas por $Q=T^{o(1)}$.

Además $|Y^\circ(x)|,|U_l(x)|\le C_A Q(1+|x|)$ en toda la recta salvo costo $\le C_A e^{-d_A Q^2}$. Para OSBD usamos (ColaUnidad) en radios $\lceil 2^m N\rceil$, $m\ge0$, a umbrales $Q2^m s$ en unidades físicas, sumando sobre ellos y absorbiendo el cambio de centrado. Para el límite usamos reflexión en los cuatro brownianos en los mismos radios reescalados. Esto justifica el recorte para el mejor valor restringido a cada lado.

En el recorte aplicamos (EntradaUnidad) y el acoplamiento del campo, eligiendo $Q^5+1\le b$ con el $b$ de esa nota. En las lecturas crudas $i=\lfloor Nx\rfloor$ se puede usar todo $x<0$ para el primer lado y $x\ge0$ para el segundo, extendiendo si hace falta el recorte en una celda. En la referencia el supremo sobre $x<0$ incluye por continuidad el valor límite en cero. El costo de comparar la entrada en $x$ y $\lfloor Nx\rfloor/N$ en la referencia es $\le S^{-1}$ salvo costo menor que toda potencia de $1/S$ por reflexión sobre la red, también para los incrementos del máximo corrido. Por tanto, salvo las excepciones descritas, en cada lado el máximo discreto tras restar $H^{K-1}_0(0)+Tt v(r_0)-r_0 j$ y dividir por $s$ difiere del correspondiente supremo continuo en $\le C S^{-e}$, tomando $0<e<1$ suficientemente pequeño. Se aplicó el acoplamiento donde hay acceso. En particular el uso de $H^+$ en el campo no modifica (SignoDiscreto).

## 3. Comparación en la malla

Por (Empate) en cada consulta la probabilidad de $|G_l(y,t)|\le C' S^{-e}$ es $\le C_{A,B}Q^{1/3}S^{-e}$. Así podemos comparar los signos simultáneamente en una malla de $O_B(Q)$ tiempos en $[1/Q,B]$ y de paso $\le 1/Q$ en posiciones desde $-Q$ hasta $Q$ con $O(Q^2)$ puntos. Basta tomar $\zeta<e/10$ y $\zeta<1/30000$. La unión de todas las excepciones cuesta $\le C Q^{-2}$. Por (ColaPosicion) de [colas](colas.md) aplicada a las duraciones $Tt$, salvo costo $\le C Q e^{-d Q^3}$ todos los valores discretos quedan en $[-Q/2,Q/2]$. En efecto el umbral en unidades de la duración es comparable a $Q t^{-2/3}$ y está dentro del rango cúbico para $T$ grande. Por monotonía la diferencia de posiciones en los tiempos de la malla es $\le 1/Q$.

Se puede incluir en esa malla cualquier lista fija de tiempos positivos. Para $l$ fijo, esto da convergencia de distribuciones finito dimensionales. El proceso $Z_T$ tiene incrementos estacionarios por [infinita §3](infinita.md), la independencia de los relojes posteriores y traslación, también para intervalos de pendientes dependientes de $T$. Esa propiedad pasa a la referencia. En $t=1$ pasa (ColaPosicion) por la desigualdad de abiertos, y por (EscalaInterfaz) se obtiene (ColaInterfaz). La simetría entonces da media cero. A $l=0$ la varianza a tiempo uno es positiva pues por (Empate) y simetría hay probabilidad $1/2$ de cada signo. La cola cúbica excluye una normal no degenerada. La escala y la estacionariedad de incrementos dan (CovarianzaInterfaz).

## 4. De la malla a la trayectoria

Sea $\widehat Z_T$ la interpolación en los tiempos $k/T$. Por (ColaPosicion), para $p\ge1$ fijo
$$
     \|\widehat Z_T(t)-\widehat Z_T(v)\|_p+
     \|\mathcal I_l(t)-\mathcal I_l(v)\|_p
                   \le C_{p,A,B}|t-v|^{2/3},\qquad v,t\in[0,B].
$$
Para la primera se usan los incrementos entre nodos, que satisfacen el control de deriva en duración $\le T(B+1)$, y la interpolación. Dentro de una sola celda el factor lineal $T|t-v|\le1$ se puede elevar a $2/3$, y basta descomponer cualquier incremento en dos partes de celda y un tramo entre nodos. Para la segunda se usan los resultados de §3.

Ambos seminormas Hölder de orden $1/2$ tienen por tanto todas las normas finitas uniformes. Para $p>6$ basta sumar sobre $m\ge0$ la norma $p$ del mayor incremento diádico de paso $B2^{-m}$ multiplicada por $2^{m/2}$, que es $\le C_{p,A,B} 2^{m(1/p-1/6)}$. La suma domina el seminorma salvo factor fijo por encadenamiento. Además
$$
       \left\|\sup_{0\le t\le B}|Z_T(t)-\widehat Z_T(t)|\right\|_p
                           \le C_{p,A,B}\log(2+T)/N
$$
por el máximo de las cuentas de avances en intervalos físicos unitarios, dominadas marginalmente por una Poisson de media uno, usando unión y cola exponencial.

Tomamos los tiempos del §3 con paso a lo sumo $1/Q$ incluyendo los extremos y agregamos cero. Salvo costo $\le C Q^{-2}$ ambos módulos a esa distancia y la diferencia con la interpolación cuestan a lo sumo $Q^{-1/4}$ cada uno, por los controles anteriores y Markov con $p$ suficientemente grande. Esto da (SegundaClase). Los mismos controles dan momentos de todo orden del supremo de cada proceso. Aplicando Cauchy–Schwarz en el fallo se obtiene la conclusión de norma $L^p$.
