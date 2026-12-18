# Soportes de las discrepancias y cuatro esperas ordinarias

**14 de diciembre de 2026.** La masa y la presencia de alguna discrepancia tienen límites conjuntos en espacio y tiempo. Se explicita la escala de las esperas al acercarse al eje y se distingue el alcance para momentos.

## 1. Observaciones a sitio y tiempo ordinarios

Tomemos el equilibrio bilateral de [212] a pendientes $r=r(1/\ell)$ y $r+\delta$, con $\ell\to\infty$ y
$$
           N=2\ell/\delta^2\to\infty,\qquad
           N\le\ell^\nu,\qquad \delta>0,\quad
           H=\ell N,\qquad D=\sqrt{\ell N/2}.                    \tag{1}
$$
Se fija $\nu\ge1$. Sólo se pide que la separación de pendientes dividida por $\sqrt\ell$ sea pequeña con el rango indicado. No es preciso que $\delta$ misma tienda a cero.

Anclamos en $(0,0)$ y escribimos
$$
    Z_i(t)=h_i^r(t)-h_i^{r+\delta}(t),\qquad
    \omega_i(t)=Z_i(t)-Z_{i-1}(t),\qquad
    d(t)=Z_0(t-)-Z_0(t).
$$
Las dos masas son no negativas, la segunda sólo puede ser positiva en marcas de la columna cero. Para $x\in\mathbb R$ escribimos $\delta_x$ para la masa de Dirac. Consideremos las medidas
$$
      \mu_N=\frac1D\sum_{i\in\mathbb Z}\omega_i(0)\delta_{i/N},
       \qquad
      \lambda_N=\frac1D\sum_{t:\,d(t)>0}d(t)\delta_{t/H}.
$$
En esta nota se lee desde un punto ordinario e independiente de una selección por masa o evento. Las medidas se observan bajo esa ley sin ponderarla. Sea
$$
      B\text{ un browniano bilateral estándar},\qquad
      M(x)=\sup_{z\le x}\{B(z)+z\},\qquad \mu=2\,dM.
$$
Denotamos por $\check\mu$ la imagen por $x\mapsto -x$. Entonces hay convergencia conjunta
$$
   (\mu_N,\operatorname{supp}\mu_N,\lambda_N,\operatorname{supp}\lambda_N)
          \ \Longrightarrow\
         (\mu,\operatorname{supp}\mu,\check\mu,\operatorname{supp}\check\mu)
                                                                    \tag{2}
$$
en la topología vaga de las medidas y la de Fell de los cerrados de $\mathbb R$. Se conserva la ley conjunta con los dos perfiles del corte cero, tomando para $\mu$ la medida de incrementos de $G_0-G_{-1}$.

Para las observaciones a ambos lados de cero sean
$$
 \begin{split}
  J^L&=\inf\{j\ge1:Z_{-j}(0)<0\},\qquad
  J^R=\inf\{j\ge1:Z_j(0)>0\},\\
  \mathcal T^+&=\inf\{s>0:Z_0(s)<0\},\qquad
  \mathcal T^-=\inf\{s>0:Z_0(-s)>0\}.
 \end{split}
$$
Se admite el ínfimo infinito. En particular el primer sitio ocupado a la izquierda, incluyendo cero, es $1-J^L$. Con $U$ uniforme en $[0,1]$ y $V$ normal estándar independiente de $U$,
$$
 \left(\frac{J^L}{N},\frac{J^R}{N},
           \frac{\mathcal T^+}{H},\frac{\mathcal T^-}{H}\right)
       \Longrightarrow \big(U V^2,(1-U)V^2,U V^2,(1-U)V^2\big).
                                                                    \tag{3}
$$

## 2. Medidas y coincidencia de los soportes

Tomamos $n=\lfloor N\rfloor$ y los índices $\xi=-\sqrt{n/N}$ y $\eta=0$ en [212]. Se obtienen exactamente $r+\delta,r$. Así [215, (1)] da convergencia de los perfiles y de las indicadoras de igualdad en todos los intervalos racionales a tiempo cero, con posiciones redondeadas por $\lfloor Nx\rfloor$, por convergencia de cada proyección finita. En efecto los perfiles en $j/N$ y divisor $D$ se obtienen de los de [212] multiplicando el argumento por $N/n$ y el valor por $\sqrt{n/N}$. Los extremos efectivos usados en [215] son convergentes. La familia numerable de indicadores toma valores en un producto compacto metrizable.

Se tiene además, en cada recuadro compacto, la convergencia conjunta en distribución de
$$
        D^{-1}Z_{\lfloor Nx\rfloor}(Ht)
                     \quad\text{a}\quad 2(M(x-t)-M(0))             \tag{4}
$$
en el sentido de aproximación uniforme por los perfiles continuos del corte inicial, conservando éstos en la convergencia. En efecto aplicamos (2) de [218] en el recuadro ampliado, sustituyendo $(x,t)$ por $(Nx/n,Nt/n)$. Los extremos en ese encierro se separan de $N(x-t)$ en $o(N)$, y el módulo del perfil inicial normalizado en tales distancias tiende a cero en probabilidad por ajuste en continuas. Se usa (4) de [215] para la ley del límite. En particular las dos medidas, que se obtienen por incrementos en espacio y por disminuciones en tiempo, convergen vagamente. Para ver el sentido temporal basta observar que la masa de $(a,b]$ es $D^{-1}(Z_0(Ha)-Z_0(Hb))$, que converge a $2(M(-a)-M(-b))$. Los límites no tienen átomos.

Precisamos el paso a los cerrados. Se puede realizar la convergencia casi segura de los perfiles interpolados e indicadores racionales y a la vez exigir eventualmente el encierro de [218] en cada compacto a lo largo de una subsucesión adicional. Esto basta por el principio de subsucesiones. Por ejemplo desde cualquier subsucesión se elige una más con fallos sumables, se usa representación de Skorokhod en el producto separable de los perfiles e indicadores y se adjuntan las demás variables por leyes condicionales. El campo de los relojes y el proceso de alturas se pueden codificar en espacios estándar mediante las marcas y las alturas ancladas en los cortes racionales. La probabilidad de los fallos medibles no cambia al hacer eso.

Todo intervalo abierto con masa límite positiva recibe masa discreta eventualmente. Así se aproxima cada punto de cada soporte límite. Para el otro sentido, en el interior de un intervalo racional donde la medida espacial límite es nula, las indicadoras de [215] fuerzan constancia exacta del perfil de diferencias de la malla espacial, entre los dos pisos, para todos los índices grandes. Esto excluye sitios en cada compacto interior del intervalo y, por [218, (2)], excluye también eventos en cada compacto interior de su reflejo temporal, pues $Z_0$ es constante en el tramo ampliado correspondiente. Todo punto exterior al soporte se recubre así con margen. Estos dos criterios dan (2). El argumento de constancia requiere el control de los ceros exactos de [215].

## 3. Ley de la brecha ordinaria

Para cualquier punto determinista $x$, la diferencia $M(x)-B(x)-x$ es exponencial de tasa dos por [215, §4]. Por continuidad, casi seguramente en un entorno de ese punto el máximo no cambia. En particular cero no pertenece al soporte y la probabilidad de que sí lo haga en las aproximaciones tiende a cero. El soporte tiene puntos a ambos lados casi seguramente, pues $M$ tiende a $\pm\infty$ en las dos direcciones correspondientes por la ley de grandes números del browniano. Por tanto las distancias a los primeros puntos de ambos lados convergen conjuntamente por (2), ya que los intervalos compactos estrictamente dentro de la brecha quedan libres y todo entorno de cada extremo recibe puntos. En el lado izquierdo espacial la diferencia de una unidad en la convención de $J^L$ desaparece al dividir por $N$. La espera temporal futura corresponde al lado espacial izquierdo por la reflexión del soporte.

Para $x,y\ge0$ la probabilidad límite de distancias espaciales izquierda y derecha mayores que $x,y$ es la probabilidad de constancia de $M$ entre $-x$ e $y$, que vale $S_*(x+y)$ por [215, (5)]. Para identificar la ley, $S_*(z)$ es la probabilidad de que el tiempo de llegada del browniano con deriva uno a un nivel exponencial independiente de tasa dos exceda $z$. Para un nivel fijo $a>0$ el tiempo de llegada $\tau_a$ satisface, si $q>0$,
$$
          \mathbb E e^{-q\tau_a}
                      = e^{-a(\sqrt{1+2q}-1)} .
$$
En efecto paramos el martingala $\exp\{\lambda(B(t)+t)-qt\}$ en $\tau_a\wedge t$ con $\lambda=\sqrt{1+2q}-1$ y pasamos al límite por la cota $e^{\lambda a}$. En el nivel exponencial la transformada se vuelve
$$
           \frac{2}{1+\sqrt{1+2q}}
                  =\int_0^1 (1+2qu)^{-1/2}\,du
                  =\mathbb E e^{-q U V^2}.
$$
Por unicidad $S_*(z)=\Pr(UV^2>z)$. Condicionando en $V^2$, la supervivencia conjunta de $UV^2,(1-U)V^2$ en $x,y$ es $\mathbb E(1-(x+y)/V^2)^+=S_*(x+y)$. Se sigue (3).

## 4. Precisión relativa y alcance de los momentos

Escribimos $A_N$ para el vector de la izquierda de (3). Para todo $P>0$ y $q\ge1$ fijos,
$$
       \Pr\{\|A_N\|_\infty>x\}\le C_{q,P,\nu}x^{-q}
                               \qquad (1\le x\le\ell^P).          \tag{5}
$$
En espacio, si no hay discrepancias en un bloque de $m=\lfloor Nx\rfloor$ sitios, coinciden las dos sumas de gradientes. Una de ellas difiere de su media en al menos $\delta m/2$. Por [216] sus normas centradas de orden $p$ son $\le C M_0\sqrt m$ con $M_0=\sqrt\ell$, pues $1/c_\xi\sim\ell$ para la otra pendiente y $m$ está dentro de un grado polinómico fijo ampliado. El cociente del umbral sobre esa escala es al menos $c_0\sqrt x$. Esta prueba admite ambas convenciones espaciales de §1. En tiempo, si no hay eventos en un intervalo de duración $Hx$, las corrientes coinciden y sus medias difieren en
$$
        Hx (v(r+\delta)-v(r))\ge Hx c\delta=Nx\delta
$$
por el apoyo $c$ de $v$. Por [217, §5] la norma $p$ de cada corriente centrada es $\le C M_0\sqrt{Nx}$, usando los avances reales $Hx c$ y $Hx c_\xi$ y [216] para la parte espacial. Por estacionariedad vale en ambas direcciones del tiempo. Se toma $p$ suficientemente grande para (5).

Sea $a^{[P]}=\min(a,\ell^P)$, aplicando el recorte a cada entrada de un vector. Convergen todos los momentos conjuntos de potencias no negativas fijas de $A_N^{[P]}$ a los de (3), por integrabilidad uniforme a orden mayor usando (5). Se obtiene además para $p\ge1$ y $0<\epsilon<1/6$,
$$
 \left\|\left|\left(\frac{J^L}N\right)^{[P]}
        -\left(\frac{\mathcal T^+}H\right)^{[P]}\right|
     +\left|\left(\frac{J^R}N\right)^{[P]}
        -\left(\frac{\mathcal T^-}H\right)^{[P]}\right|\right\|_p
                              \le C_{p,P,\nu,\epsilon} N^{-1/3+\epsilon}.
                                                                    \tag{6}
$$

En efecto el encierro (2) de [218] en la columna cero vale en los tiempos físicos de módulo $\le 3H N^\epsilon$ con radio $b_N=\lceil N^{2/3+\epsilon}\rceil$ en el corte cero y fallo $O_q(N^{-q})$ para todo $q$ fijo. En esa prueba basta usar los tiempos de malla $\ell m$ con $|m|\le 4N^{1+\epsilon}$ y los sitios requeridos para leer hacia atrás. El error de posición central es $O(N^{1/2+\epsilon})$ por [218, (3)] y los radios de origen tienen norma de cualquier orden fijo $\le C_q N^{(2/3)(1+\epsilon)}$. Ambas potencias son estrictamente menores que $2/3+\epsilon$. El número de pruebas sigue siendo polinómico y el paso entre tiempos usa la misma monotonía. En concreto
$$
       Z_{\lfloor -Nt\rfloor-b_N}(0)\le Z_0(Ht)
                              \le Z_{\lfloor -Nt\rfloor+b_N}(0)
                              \qquad(|t|\le 3N^\epsilon).
$$
Cuando $J^L,J^R\le N^{1+\epsilon}$ esto da
$$
     \left|\mathcal T^+/H-J^L/N\right|+
     \left|\mathcal T^-/H-J^R/N\right|\le 2(b_N+2)/N .
$$
Por ejemplo antes de $(J^L-b_N-2)/N$ el comparador inferior para tiempo positivo es no negativo y después de $(J^L+b_N+2)/N$ el superior es negativo dentro del intervalo de control. Para tiempos negativos se intercambian los signos y los comparadores. El recorte conserva la desigualdad. Por (5) con grado ampliado para cubrir $N^\epsilon$, el caso excluido cuesta $O_q(N^{-q})$ a orden arbitrario. En los fallos aplicamos Hölder con las normas de orden $2p$ de los cuatro tiempos **recortados**, uniformes por (5). Se obtiene (6).

## 5. Comparación y limitación

La prueba de (2) en espacio y la transformada retoman el cap. 33 §§4–5 del tomo II de la carpeta superior en la versión y con las revisiones de [215, §5]. Para el orden de las cuatro esperas y la comparación se usaron los caps. 186 y 187 §1 del tomo VIII de esa línea, archivo `../avances/objetivo_2/manuscrito_saltos.md`, `9566b0e75bf78ac0`, dictámenes favorables en `../avances/objetivo_2/saltos/revision.md` §§13–14, `c6c8b8635ce08111`, consultados el 14 de diciembre. El paso de `../avances/prueba_objetivo.md`, `7aee037f6303ef62`, §84 de dos sumas centradas a una cola del primer desacuerdo tiene dictamen favorable en `../avances/revision.md` §§83–84, `1714334f4b805f09`. Se hizo en (5) con las cotas de momentos de esta línea, independientes de ese resultado y de [215]. En lugar de $2\chi(r)/\delta^2$ usamos $2\ell/\delta^2$ demostrado directamente por (1) de [212] y la recuperación del átomo. Las potencias de $\ell$ y las constantes están cuantificadas para cada $\nu,P$ fijo.

La cota exponencial interior del §84 de la otra prueba tiene constantes dependientes del compacto. No da con ese enunciado una cola integrable uniforme en todas las distancias para $c\downarrow0$. El recorte de §4 se exige solamente para los enunciados de momentos que se prueban aquí. Las convergencias (2) y (3) son para las observaciones completas.
