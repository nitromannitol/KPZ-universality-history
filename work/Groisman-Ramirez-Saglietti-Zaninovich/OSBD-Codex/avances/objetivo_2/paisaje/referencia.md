# Comprobación de las hipótesis en el paisaje dirigido

La referencia $R$ es el paisaje dirigido en la convención de [Dauvergne, Ortmann y Virág, *The directed landscape*](https://arxiv.org/pdf/1812.00309), abreviado DOV. La salida desde $h$ es $\sup_x(h(x)+R(x,0;y,t))$. Usamos su identificación en ley con el punto fijo KPZ, [Dauvergne y Zhang, ecuación (6)](https://arxiv.org/pdf/2412.13032), y la normalización de [Matetski, Quastel y Remenik, *The KPZ fixed point*](https://arxiv.org/pdf/1701.00018), abreviado MQR. Se comprueban aquí los requisitos de [identificación §1](identificacion.md).

## 1. Geometría y estacionariedad

Por DOV, definición 10.1, lema 10.2 y teorema 10.9, hay continuidad, composición simultánea, independencia en intervalos de interiores disjuntos, estacionariedad y cambio de escala. Para las duraciones individuales las leyes normalizadas $D_t$ son la ley de $R_1$. Por las dos estacionariedades espaciales (traslación común y cizalla), $R_1(x;y)+(x-y)^2$ es estacionario también en las dos variables por separado. En el cuadrado unidad su supremo en módulo tiene todos los momentos por DOV, proposición 10.6. Esto comprueba (Par) y por [identificación §2](identificacion.md) también (Recorte).

Por MQR, teorema 4.5(ii), la salida desde $\beta$ anclada de nuevo en cero tiene la ley de $\beta$, browniano bilateral de varianza 2. Sea $m_t=\mathbb E(R_t\beta)(0)$, finita por (Global). La composición y la independencia de la losa siguiente dan $m_{s+t}=m_s+m_t$ al restar en la entrada de la segunda losa el valor en cero, que se suma por separado. No es preciso que ese valor sea independiente de los incrementos del perfil. Por escala $m_t=t^{1/3}m_1$, luego $m_1=0$. Para la deriva $2u$, en el supremo a tiempo uno y destino cero se completa el cuadrado $2ux-x^2=u^2-(x-u)^2$. Tras poner $x=u+z$, se resta y se suma $\beta(u)$ y se usa la estacionariedad del campo corregido en la primera variable. La media es $u^2$. Así vale (Est).

## 2. El adjunto de la transición estacionaria

Demostramos (Adj) partiendo de la cadena de TASEP con saltos hacia abajo de altura dos en los máximos estrictos, a tasa uno por sitio. Tomamos pendientes de altura independientes, uniformes en $\{-1,1\}$, y altura cero en el origen al inicio. En tiempo microscópico $s$ llamamos $H_s$ al perfil, $H_s^\circ=H_s-H_s(0)$ y $C_s=H_s(0)-H_0(0)$. Se cumple
$$
  (H_0^\circ,H_s^\circ,C_s)
         \ \overset{\rm ley}=\ (-H_s^\circ,-H_0^\circ,C_s).
 \tag{Inversion}
$$

En un anillo de longitud par con igual número de cada signo tomamos la medida uniforme de los incrementos. Un máximo intercambia $+,-$ por $-,+$, y en cada configuración la cantidad de máximos es la de mínimos. Por tanto la medida es estacionaria y el generador adjunto hace los intercambios inversos con tasa uno. Cambiar de signo el perfil invertido en tiempo da de nuevo la cadena de partida. El número de intercambios en el sitio cero se conserva bajo esa transformación y $C_s$ es menos dos veces ese número. Esto prueba la identidad finita para perfiles anclados. Al crecer el anillo, para tiempo microscópico fijo y cualquier conjunto finito de sitios se pasa a la recta. Las pendientes locales convergen a las independientes por muestreo sin reemplazo, y para que la información desde distancia $m$ influya en una lista fija de sitios debe haber una cadena de al menos $m-O(1)$ relojes vecinos ordenados en tiempo. La suma de sus esperanzas se acota por una cola de $\sum_j C^j s^j/j!$ por cada sitio consultado. El mismo argumento controla el número de intercambios en cero. Así se obtiene (Inversion) en la recta y la estacionariedad de sus incrementos.

Fijamos $t>0$. En la escala de MQR, ecuación (3.1), ponemos $s=2e^{-3/2}t$, $e\downarrow0$, y usamos
$$
   h^e(t,x)=\sqrt e\,[H_s(2x/e)+e^{-3/2}t]
$$
con interpolación lineal. Por MQR, teorema 3.13, se da la convergencia conjunta del dato inicial y la salida hacia $(\beta,R_t\beta)$, con paisaje independiente del dato inicial. Detallamos las cuestiones topológicas de este uso.

* Los perfiles iniciales convergen por Donsker con los factores $\sqrt e,2/e$. También convergen en el espacio de perfiles continuos sublineales de [identificación §5](identificacion.md), pues el máximo de los incrementos centrados hasta radio $2^{j+1}$ tiene segunda norma $\le C 2^{j/2}$ para $j\ge0$, uniformemente para $e\le1$. La suma de las probabilidades de exceder $\eta 2^j$ en las coronas con $j\ge J$ es $\le C\eta^{-2}2^{-J}$. Combinando recortes continuos y convergencia en compactos se obtiene la afirmación. Ello implica convergencia en el espacio UC de MQR, §3.1, por la envolvente lineal común para toda sucesión convergente y la convergencia local uniforme.
* Se puede realizar la convergencia inicial casi seguramente en ese espacio sublineal y aplicar la versión determinista del teorema 3.13 condicionalmente en la entrada, ya que los relojes son independientes. Integrar contra tests continuos acotados del par da la convergencia conjunta en UC.
* Se obtiene convergencia conjunta en $C_{\rm loc}$ en este caso. En efecto el perfil final reanclado es ajustado allí por estacionariedad de los incrementos. La altura final en cero es ajustada porque es la diferencia entre el máximo final en $[-1,1]$, ajustado por la convergencia UC a un perfil continuo finito, y el máximo allí de la versión reanclada. La continuidad de aquel máximo en perfiles límite continuos sigue por la cota superior del hipógrafo en el compacto y aproximación de un maximizador por puntos interiores. Para identificar extracciones en $C_{\rm loc}$ se puede usar de nuevo el espacio sublineal para el perfil reanclado y sumar la altura ajustada, obteniendo la misma ley en UC. Las evaluaciones racionales son medibles en UC y determinan la ley continua.

La tercera coordenada de (Inversion) admite cualquier centrado determinista común, en particular el de $h^e(t,0)$. Al pasar al límite, si $\gamma=R_t\beta-(R_t\beta)(0)$ y $X=(R_t\beta)(0)$, se obtiene
$$
                   (\beta,\gamma,X)\overset{\rm ley}=(-\gamma,-\beta,X).
$$
Para $\Psi\ge0$ se integra la primera ley contra $\int dz\,\Psi(z+\beta,z+X+\gamma)$. En la segunda queda $\int dz\,\Psi(z-\gamma,z+X-\beta)$. Cambiando $w=z+X$ en esta integral se obtiene
$$
         \int dw\,\Psi\big(w-R_t\beta,\ w-\beta\big).
$$
Como $w-\beta$ tiene medida $\mu$ al integrar y $R$ es independiente de $\beta$, y $-R_t(\beta-w)=w-R_t\beta$, se tiene (Adj). En particular se conservó el corrimiento global aleatorio durante la inversión.

## 3. Tubos independientes por remuestreo en LPP browniano

Por cambio de escala basta $R_1$. Fijemos $D$ grande y un conjunto finito $\mathcal Y$ de destinos. Construiremos en la misma ley núcleos $R^{[y]}$, $y\in\mathcal Y$, cada uno marginalmente de ley $R_1$, independientes para subfamilias a distancias mutuas $>2D$, y tales que
$$
  \mathbb P\{ R^{[y]}(x;y)=R_1(x;y)
               \text{ para todo } |x-y|\le D/4\}
                  \ge 1-C_jD^{-j}
                  \qquad (j>0).
 \tag{Copias}
$$

En las coordenadas de DOV, teoremas 1.5 y 1.8, los extremos de la conexión browniana a tiempo uno están en
$$
        (2x n^{-1/3},0),\qquad (1+2y n^{-1/3},-n).
$$
En la fila $i$ y la coordenada horizontal $a$ el tubo para $y$ es
$$
                \left|\frac{i+na}{2n^{2/3}}-y\right|\le D.
$$
Se mantienen los incrementos del ambiente browniano dentro de ese conjunto determinista y se toman nuevos incrementos independientes en el complemento, usando una familia nueva por $y$. Esto se realiza fila a fila con los incrementos sobre intervalos disjuntos y anclando el movimiento en cero. Cada copia tiene la ley original, y subfamilias con la separación indicada usan conjuntos disjuntos de incrementos originales además de sus fuentes privadas. La independencia es conjunta.

Para $x=y-D/4,y+D/4$, en cada uno de los dos ambientes, original y copia $y$, la probabilidad de que una trayectoria maximizadora fijada salga del tubo tiene límite superior $\le C_jD^{-j}$ en $n$. En efecto, por DOV, teoremas 1.7, 1.8 y 13.5, para extremos deterministas el gráfico en la coordenada $(i+na)/(2n^{2/3})$ converge tras la parametrización afín a la geodésica de esos extremos. Basta convergencia en ley, que también se obtiene pasando a subextracciones con convergencia casi segura en compactos en el acoplamiento del teorema 1.5. Las partes verticales de un salto quedan entre los valores laterales, incluyendo en los extremos los valores inicial y final dados. La geodésica de duración uno difiere de su recta por un proceso cuya norma suprema tiene momentos de todo orden independientes de los extremos, por la cizalla del lema 10.2 (que suma una corrección telescópica a lo largo de cada partición temporal) y la cota del teorema 1.7 sólo para los extremos espaciales cero y duración uno. La recta está a distancia a lo sumo $D/4$ de $y$.

Si las dos trayectorias extremas están en el tubo, para cada $x$ intermedio hay una óptima en él. A las dos trayectorias se les agrega una óptima cualquiera desde $x$ y se ordenan las tres listas de tiempos de paso de fila coordenada a coordenada, incluyendo el tiempo inicial y el final. Las tres listas ordenadas siguen siendo no decrecientes, con los tres pares de extremos prescritos. La suma de los tres premios se conserva porque en cada fila se conservan las listas de entradas y salidas y el cobro es la diferencia de dos valores brownianos. Por optimalidad previa, las tres nuevas listas son óptimas. En cada coordenada la mediana queda entre los dos valores de las trayectorias extremas originales. Por convexidad del intervalo del tubo en cada fila la trayectoria media se queda en él. Esto vale para todos los $x$ intermedios en el mismo suceso. Si ocurre en ambos ambientes, el máximo en ambos es el máximo restringido, calculado con los mismos incrementos. Los centrados deterministas de DOV se conservan.

Extraemos un límite conjunto del núcleo normalizado original y de todas las copias, por ajuste marginal y finitud de $\mathcal Y$. A tiempos 0 y 1 los núcleos se consideran en compactos de posiciones donde hay acceso para todo $n$ grande y son continuos por maximización en el símplex de tiempos de salto. Equivalentemente se puede extraer sólo en una red numerable densa y extender por continuidad de las leyes marginales. La independencia requerida se conserva en el límite. El evento de coincidencia de las secciones en el compacto es cerrado, de modo que la cota inferior para su probabilidad pasa al límite. Se obtiene (Copias) por cada destino con una cota que no depende del tamaño de la lista.

Finalmente $\xi_y=R^{[y]}$ se toma independientemente del browniano de entrada junto con la referencia original. Se calcula la corriente usando la copia con $|x-y|\le D/4$ y se trunca entre $\pm D$ en el destino $y$. Por (Copias) y (Recorte) a radio $D/4$, excluyendo también $|X(y)|\ge D/4$ para que el truncamiento menor sea inactivo, esto coincide con la corriente original salvo probabilidad $\le C_jD^{-j}$ por los momentos uniformes. El caso de $D$ acotado se cubre aumentando las constantes. Se ha verificado (Tubos) y con ello todas las hipótesis para la referencia.
