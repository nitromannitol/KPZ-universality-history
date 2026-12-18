# Intensidades y brechas cuando cada sitio o evento cuenta una vez

**14 de diciembre de 2026.** Se comparan tres observaciones. Elegir un origen ordinario y retroceder hasta el punto anterior pondera la brecha por longitud. La ley de Palm por punto cuenta una vez cada sitio ocupado o cada marca de transferencia positiva. La ley por unidad pondera cada uno de ellos por su masa.

## 1. Dos escalas de intensidad

En las condiciones de [224], sea $p_s=\Pr\{\omega_0(0)>0\}$ y sea $p_t$ el número medio de eventos con $d(u)>0$ por unidad de tiempo en la columna cero. Las leyes $P_s^\circ,P_t^\circ$ son las de Palm **por punto**. En espacio se condiciona en $\omega_0(0)>0$, en tiempo se usa (2) de [220] con cada $d(u)$ reemplazado por uno en la suma sobre las marcas de discrepancia positiva y con $p_t$ en vez de $\Delta v$. Se traslada el evento observado al origen. Son diferentes operaciones de las del §1 de [220], donde se pondera por masa. En particular los cambios desde estas leyes por punto a las de [220] tienen densidades
$$
              \frac{p_s \omega_0}{\delta},\qquad
              \frac{p_t d(0)}{\Delta v},                         \tag{1}
$$
respectivamente, al tomar también las marcas y los estados previos a la actualización en la observación temporal.

Para cada $\epsilon>0$ y algún $b>0$ según $\nu$,
$$
 \begin{split}
     c_\epsilon N^{-1/2-\epsilon}&\le p_s\le C N^{-b},\\
     c_\epsilon H^{-1/2-\epsilon}&\le p_t
       \le \sqrt{2/H}\,(1+C N^{-1/2}),\qquad H=\ell N .
 \end{split}                                                      \tag{2}
$$
En particular $p_t=H^{-1/2+o(1)}$. La cota superior espacial se precisará por separado. Las constantes pueden depender de $\nu$.

En efecto en una marca del reloj cero la masa transferida es
$$
         D_0=(\eta_0^{r+\delta})^+-(\eta_0^r)^+
$$
evaluada justo antes de la marca. Por compensación del reloj unitario con integrando predecible y estacionariedad,
$$
    p_t=\Pr(D_0>0),\qquad
    \mathbb E D_0=\Delta v=\sqrt{2/H}\,(1+O(N^{-1/2})),
$$
con el par del lado derecho en ley ordinaria a tiempo determinista. La última igualdad se sigue de [218, (3)] como en [220, (3)]. La primera identidad vale asimismo con un test del estado previo en ambos lados, ponderando por $\mathbf1_{\{D_0>0\}}$ bajo la ley ordinaria. Las fórmulas (1) se siguen de las definiciones. Por integralidad $p_t\le\mathbb E D_0$ y por [216, (2)] todos los momentos de $D_0$ son acotados. En espacio $\mathbb E(\omega_0/\sqrt\ell)=\sqrt{2/N}$ y sus momentos son acotados por la misma nota. Por Hölder, para una variable $X$ de cualquiera de esos dos tipos,
$$
      \Pr(X>0)\ge\left(\mathbb E X/\|X\|_q\right)^{q/(q-1)}\quad (q>1).
$$
Se obtienen los minorantes tomando $q$ grande. La cota superior espacial inicial se deduce de [222, (2)] a $n=\lfloor N\rfloor$ con índices $-\sqrt{n/N},0$ y longitud $1/n$, usando $1-S_*(z)\le C\sqrt z$. En tiempo (2) implica por ejemplo que la multiplicidad media por evento es $\le C_\epsilon H^\epsilon$ para todo $\epsilon>0$.

## 2. Inversión de la ley de Palm

Escribimos $(p,R,P^\circ)=(p_s,N,P_s^\circ)$ o $(p_t,H,P_t^\circ)$. Sea $G$ la distancia hasta el siguiente punto bajo $P^\circ$ en unidades físicas, y sea $Q$ la ley de esa brecha ponderada por longitud. Se tiene
$$
      p\mathbb E^\circ G=1,\qquad dQ=pG\,dP^\circ .
                                                                    \tag{3}
$$
En la ley ordinaria la longitud de la brecha que contiene al origen tiene esa distribución $Q$ y se escribe, en espacio y tiempo respectivamente,
$$
               J^L+J^R-1,\qquad \mathcal T^++\mathcal T^-.
$$

Para justificar (3), con probabilidad uno los conjuntos tienen puntos arbitrariamente lejanos a ambos lados por (1) de [224], estacionariedad y una lista numerable de traslaciones enteras. Son localmente finitos. En espacio asignamos cada entero al anterior punto incluyendo el propio. Para una función $f\ge0$ de la longitud de la brecha que contiene al origen, su media ordinaria es
$$
    \sum_{j\ge0} p\,\mathbb E^\circ
                     \big[\mathbf1_{\{G>j\}} f(G)\big]
                         =p\,\mathbb E^\circ[G f(G)] .
$$
En tiempo se asigna cada intervalo semiabierto desde un evento hasta el siguiente al extremo inicial. Por estacionariedad la medida media de los pares formados por un punto y la longitud de su brecha siguiente es $p\,dt\,P^\circ(G\in dg)$. Se verifica en rectángulos usando la definición por suma de puntos y la invariancia por traslación de la primera coordenada. Integrando allí $\mathbf1_{\{-g<t\le0\}}f(g)$ se obtiene la misma identidad. Se ha usado que la propiedad de tener brechas finitas en todos los puntos se conserva al promediar sobre los puntos de una ventana. Ahora basta tomar $f=1$ y luego cualquier $f$.

## 3. El extremo macroscópico de las dos leyes

Sea $V$ normal estándar y
$$
      \Pi(x)=\int_x^\infty\frac{e^{-v/2}}{\sqrt{2\pi}\,v^{3/2}}\,dv
                     \qquad (x>0).
$$
Hay $\alpha>0$ según $\nu$ tal que simultáneamente para todo $x>0$ y en ambos casos
$$
 \begin{split}
   |Q(G/R>x)-\Pr(V^2>x)|&\le C N^{-\alpha},\\
   |p R\,P^\circ(G/R>x)-\Pi(x)|&\le C N^{-\alpha}/x .
 \end{split}                                                       \tag{4}
$$
Para $a\ge1$ fijo y para $a$ en cierto intervalo abierto a la izquierda de uno en el caso espacial, existe $\alpha_a>0$ con
$$
        p R^{1-a}\mathbb E^\circ G^a
           =\mathbb E |V|^{2a-2}+O_{a,\nu}(N^{-\alpha_a}).         \tag{5}
$$
Se tiene también, para $0<x\le1$,
$$
       \sqrt x\,p R\,P^\circ(G>Rx)
              =\sqrt{2/\pi}+O\!\left(\sqrt x+N^{-\alpha}/\sqrt x\right).
                                                                    \tag{6}
$$
En particular $G/R\to0$ en probabilidad bajo la ley por punto por (2) y (4). La ley no degenerada de $V^2$ corresponde al sesgo por longitud, que da más peso a las brechas largas.

Por [224, (2)] y (3) de esta nota se acopla $G/R$ bajo $Q$ con $V^2$ con error en norma de cualquier orden fijo acotado por una potencia negativa de $N$. El redondeo espacial contribuye $1/N$. El módulo $C\sqrt h$ para intervalos de longitud $h$ bajo la ley de $V^2$ da por Markov la primera línea de (4). Para la segunda se integra $y^{-1}\mathbf1_{\{y>x\}}$ bajo las dos leyes. La variación total de esa función es $2/x$, y la integral para $Q$ es $p R P^\circ(G>Rx)$. La densidad de $V^2$ produce $\Pi$. La diferencia entre $\Pi(x)$ y $\sqrt{2/\pi}\,x^{-1/2}$ es acotada, por integración de $|1-e^{-v/2}| v^{-3/2}$ entre cero e infinito, lo que da (6).

Por (3) el lado izquierdo de (5) es $\mathbb E_Q (G/R)^{a-1}$. Si $a\ge1$, se obtiene (5) por el acoplamiento y los momentos, con igualdad exacta para $a=1$. Supongamos $0<\alpha<1/2$ disminuyéndolo si hace falta. Para $1-\alpha<a<1$ en espacio, se cambia $y^{a-1}$ por $\max(y,1/N)^{a-1}$. No se cambia el valor en la red, la variación cuesta $N^{1-a}$ al aplicar (4) y al reponer la función original en $V^2$ el costo es $O_a(N^{1/2-a})$. Esto prueba el alcance afirmado.

En ambas observaciones se obtiene ya la parte del momento crítico que proviene de distancias macroscópicas e intermedias hasta cierta potencia. Para $N^{-\alpha}\le x\le1$,
$$
       p\sqrt R\,\mathbb E^\circ
          [\sqrt G\,\mathbf1_{\{Rx<G\le R\}}]
                   =\frac{\log(1/x)}{\sqrt{2\pi}}+O(1).           \tag{7}
$$
En efecto se integra $y^{-1/2}\mathbf1_{\{x<y\le1\}}$ bajo $Q$, con error frente a la normal al cuadrado $\le C N^{-\alpha}/\sqrt x$. En esta última ley se integra $e^{-y/2}/(\sqrt{2\pi} y)$. En particular (7) da un minorante de orden $\log N$ para el momento normalizado sin recorte.

Para $a<1$ el uso aislado de (4) resulta insuficiente si el extremo inferior de las brechas está demasiado cerca de cero. En tiempo sólo tenemos directamente $Q(G/H\le x)\le p_t H x\le C\sqrt H x$ por (2). El factor $\sqrt H$ no está acotado por una potencia fija de $N$ en todas las sucesiones admisibles. Por eso no usamos ese argumento para extender (5) en tiempo.

## 4. Dependencias

Se comparó con el cap. 216 §1 del tomo X, archivo `../avances/objetivo_2/manuscrito_microscopico.md`, `c5bb61e3e006d257`, controlado en `../avances/objetivo_2/microscopico/revision.md`, `b68d26607ab163f3`, §§9–10. Usamos allí la distinción de los dos sesgos y la compensación en la ley ordinaria. No se usó la construcción para pendiente única. Para (3)–(7) se siguieron las identidades del tomo II caps. 33 §5, 34 §4 y 36 y del tomo VIII cap. 187 §§2–3. Los archivos y versiones corresponden a [215, §5] y [219, §5], consulta del 14 de diciembre, con dictámenes favorables para esos pasos en §§5–6, 8 y 14 de la revisión del tomo II y §§13–14 de la del VIII. Las identidades de Palm se han demostrado aquí, incluida la inexistencia de una componente vacía. La tasa se basa en [224]. La cota de bloque corto interior, que en la demostración del cap. 187 permite cubrir todo $a>1/2$, no se trasladó como hipótesis uniforme.
