# El frente visto desde atrás y las dos orientaciones

15 de diciembre de 2026, Santiago. Candidata adicional a [N257 §§5–8](pulso.md). No cambia el dictamen de la revisión. Se obtienen una relación exacta en ley a tiempo finito, un tiempo de acoplamiento, el perfil límite de gradientes del frente, su convergencia local al estado superior y comparaciones de primer momento. El signo del precio crítico permanece abierto.

## 1. Notación y contacto forzoso en la pared

Mantenemos el experimento físico de [N255 §2](../alternativas/pulso.md), con muro $N$ de tasa $0<\alpha\le1$, que en cada llegada aplica además la marca de la nueva fila. Los relojes ordinarios por encima son independientes de $N$. Para $j\ge0$ denotamos por $H_t^{\rm p}(j)$ el premio hasta la pared, admitiendo $-\infty$ sin acceso, y por $B_j(t)=H_t^{\rm p}(j)-H_t^{\rm p}(0)$ la diferencia de N257. Los límites se escriben $B_j$. Se usa la misma pared para todos los horizontes.

Para $j\ge1$ sea $T_j$ la primera vez en que la punta directa más rápida desde $j$ toca la pared. Cuando la separación es positiva, aumenta en uno a tasa uno con el primer anillo ordinario de la fila siguiente y baja en uno a tasa $\alpha$ con el siguiente descarte. Es una caminata de tasas constantes hasta la llegada al cero. En efecto el reloj de la fila siguiente sigue siendo ordinario durante esa competencia y se usan incrementos nuevos al cambiar la punta o la pared. Por ruina de la caminata sesgada y por reflexión en el caso simétrico,
$$
  \mathbb P_\alpha(T_j<\infty)=\alpha^j,\qquad
  \mathbb P_1(T_j>t)\le Cj/\sqrt{t}\quad(t\ge1).
 \tag{Contacto}
$$
La primera fórmula para $\alpha<1$ se obtiene deteniendo $\alpha^{D}$ en $0$ o $L>j$, con $D$ la separación, y dejando $L\to\infty$. La cota para la caminata simétrica es la de [N251 §2](../alternativas/critica_colas.md). Por el orden de las puntas los tiempos $T_j$ son no decrecientes en $j$.

En $T_j<\infty$ **todo camino que parte de cualquier $i\in[0,j]$ y llega a un borde posterior pasa por la misma fila $N_{T_j}$ en ese instante**. En efecto su posición está entre la pared y la punta, contando la marca de llegada. La continuación desde $N_{T_j}$ es independiente de qué prefijo de trayectoria se elija, en sentido determinista de composición de los premios. Así
$$
       B_i(t)=B_i(T_j)\qquad(0\le i\le j,\ t\ge T_j).
 \tag{Fijación}
$$
Esta igualdad vale incluso al pedir un destino posterior diferente o maximizar con otros premios terminales, siempre que la continuación admita al menos una ruta de valor finito desde el punto común y que el máximo sea finito. El argumento requiere que la punta toque **la pared**. La sola reunión de dos puntas rápidas por encima de ella no basta.

En particular a tasa uno se pueden calcular exactamente las ventajas finales de un prefijo en una región aleatoria finita, con el error de (Contacto) al cortar en duración $t$. Para $\alpha<1$ también se puede comparar con tasa uno mediante adelgazamiento de la pared de tasa uno usando los mismos relojes físicos ordinarios. Si no se rechaza ningún salto hasta $T_j$ de la pared original, las ventajas finales de ambas coinciden en ese prefijo. Para $K=N_{T_j}$ de la pared original,
$$
    \mathbb E_1\alpha^K=(1-\sqrt{1-\alpha})^j.
$$
En efecto cada paso descendente cuenta para $K$. Para bajar un nivel, la función generatriz $z$ satisface $z=\alpha/2+z^2/2$ por descomposición al primer paso y reinicio de la caminata. Se toma la raíz menor para $\alpha<1$ y se itera al bajar $j$ niveles. Esto acota la distancia en variación total por $1-(1-\sqrt{1-\alpha})^j$. No se deduce una tasa para las medias de variables no acotadas.

## 2. Una identidad a duración finita entre las dos últimas filas

En una evolución **directa desde la semilla** en cero con el resto de alturas $-\infty$, denotamos por $R_t$ la última fila alcanzada. Para $0<\alpha\le1$ admitimos en este apartado una modificación. Al avanzar por primera vez a una fila nueva se usa un reloj de tasa $\alpha$, mientras que las filas ya alcanzadas evolucionan a tasa uno. De manera equivalente se examinan los anillos ordinarios de la primera fila aún no alcanzada, se aceptan con probabilidad $\alpha$ y se deja de usar ese filtro en la fila una vez alcanzada. El nuevo valor al llegar es el de la punta anterior más uno. A tasa uno es el OSBD ordinario.

Llamamos $Y_i(t)$ a la altura $i-1$ filas detrás de $R_t$, para $i\ge1$. En particular $Y_1(t)=F^{\to,\alpha}_t$ da el máximo premio de la última fila en esta orientación. Sea $S$ exponencial de tasa $\alpha$ independiente. Vale a cada horizonte determinista $t$
$$
 \left(H_t^{\rm p}(0), (H_t^{\rm p}(j))_{j\ge1}\right)
 \overset{\rm ley}{=}
 \begin{cases}
   (0,(-\infty)_{j\ge1}),&S>t,\\
   \left(1+Y_1(t-S),
     (1+\max(Y_j(t-S),Y_{j+1}(t-S)))_{j\ge1}\right),&S\le t .
 \end{cases}
 \tag{Dos-frentes}
$$
En particular con $\alpha=1$, si $F_t=H_{0,t}(-D_t,0)$ es el premio en la última fila accesible al explorar hacia atrás como en N251, y $F^{\to}_t=F^{\to,1}_t$ el de la orientación directa, se obtiene
$$
     F_t\overset{\rm ley}{=}
     \begin{cases}0,&S>t,\\
                   1+F^{\to}_{t-S},&S\le t.
      \end{cases}
$$
Hay que conservar la espera inicial incluso cuando sólo se comparan las medias.

Para verificarlo, tomamos la lista inversa $A$ de N257 §8 numerada desde cero. Su estado inicial es $(0,-\infty,\ldots)$. Las marcas interiores no cambian nada hasta el primer movimiento del borde, de tiempo $S$. Allí la lista resulta $(1,1,-\infty,\ldots)$. Desde entonces, con la unidad inicial restada, la representación de la lista es
$$
          A_0-1=Y_1,\qquad
          A_j-1=\max(Y_j,Y_{j+1})\quad(j\ge1).
$$
En efecto una marca ordinaria en $i\ge1$ reemplaza $Y_i$ por $1+\max(Y_i,Y_{i+1})$. Esto suma uno a $A_i$ y reemplaza $A_{i-1}$ por $\max(A_{i-1},1+A_i)$ con los valores previos. Un movimiento del borde inserta $Y_1+1$ delante de $Y_1,Y_2,\ldots$, por lo que $A$ pasa a $(A_0+1,A_0+1,A_1,\ldots)$ exactamente como en la lista. En coordenadas móviles los relojes que efectúan estas operaciones son independientes por los incrementos frescos. En tiempo acotado hay un número finito de filas finitas. Esto prueba la identidad conjunta. La identificación de $H_t^{\rm p}(0)$ a tasa uno con la ley de $F_t$ usa el acoplamiento sin rechazo de N255 §2 y N257 §8.

Escribamos $q_t=\mathbb E(U_0^t)^-$ y $q=\mathbb E U_0^-=\beta-1$, con la notación de N251. Por (Última) de esa nota y la convolución exponencial,
$$
      \boxed{\displaystyle\mathbb E F_t^{\to}
                            =\mathbb E F_t+q_t.}
 \tag{Media-directa}
$$
En detalle $m(t)=\mathbb E F_t=\int_0^t e^{-(t-u)}(1+\mathbb E F_u^{\to})\,du$, luego $m'=1+\mathbb E F_t^{\to}-m=1+q_t$. Las medias son continuas por ausencia de saltos deterministas y dominación en intervalos finitos por los conteos relevantes o el máximo de premios de N251 §4. Para $q_t$ alcanza el conteo de la propia fila sobre un intervalo acotado en la realización desde todo infinito a tiempo cero. Esta prueba sólo usa una identidad marginal a cada $t$.

## 3. Un proceso estacionario de gradientes detrás de la punta

En adelante trabajamos a tasa uno salvo donde se indique. Para la orientación directa usemos
$$
    Z_i(t)=Y_{i+1}(t)-Y_i(t),\qquad i\ge1.
$$
En las posiciones aún fuera de la zona finita ponemos $Z_i(t)=-\infty$, también cuando ambas alturas son $-\infty$. Al principio todas las coordenadas son $-\infty$. Una marca en $i$ deja $-1-Z_i^-$ en $i$ y suma $f(Z_i)=1+Z_i^+$ a $i-1$ si $i\ge2$. Un avance de la punta inserta $-1$ delante de toda la lista. Hay una excepción en la interpretación de la regla interior cuando las dos alturas correspondientes son infinitas. Entonces $Z_i$ y, para $i\ge2$, también $Z_{i-1}$ valen $-\infty$, por lo que el envío de una unidad no tiene efecto. La regla de los gradientes sigue siendo válida. Es monótona con el mismo ambiente. La construcción por conos es finita para cualquier lista durante un intervalo finito, ya que la influencia desde la derecha consultada hacia atrás avanza a tasa uno y los desplazamientos sólo recortan esa consulta.

En un ambiente de relojes móviles bilateral, iniciar en $-\infty$ en un pasado cada vez anterior da coordenadas no decrecientes al corte. Denotamos su límite por $Z_i$. Es finito e integrable para cada $i$. Para verlo, consideremos la cantidad
$$
     L_i(t)=\max(Y_i(t),Y_{i+1}(t))-Y_1(t)
$$
y hagamos la comparación a duración aleatoria. A horizonte $t+1$ en (Dos-frentes), en $S\le1$ el proceso posterior dura al menos $t$ y el vector de gradientes domina en ley al de duración $t$. Como
$$
 L_i(t)=\sum_{k=1}^{i-1}Z_k(t)+Z_i(t)^+ ,
$$
con suma vacía cero, esta función es creciente en todas las coordenadas. Por tanto
$$
         (1-e^{-1})\mathbb E L_i(t)^+
                         \le \mathbb E B_i(t+1)^+\le\mathbb E B_i^+<\infty.
$$
Las $Z_i$ quedan por encima de $-\infty$ una vez que hubo al menos $i$ inserciones. En el límite desde el pasado, su parte negativa se acota por uno más el número de marcas propias que ha sufrido la posición física desde la inserción correspondiente, pues los envíos sólo pueden aumentar el valor. La edad es la distancia al $i$-ésimo avance más reciente y tiene ley $\Gamma(i,1)$. Condicionado en los avances, el conteo de marcas propias es Poisson de esa media por independencia de los relojes móviles interiores. La cota tiene primer momento $1+i$. Convergencia monótona de $L_i^+$ y la desigualdad $Z_i^+\le L_i^++\sum_{k<i} Z_k^-$ en el límite prueban por inducción la finitud e integrabilidad positivas. La compatibilidad bajo evolución vale por el cono finito y la estabilización de entradas enteras. La ley obtenida es estacionaria y los $Z_i(t)$ desde la semilla convergen a ella en cada prefijo.

Por (Dos-frentes), pasando al límite en las leyes de los prefijos y usando que $t-S\to\infty$,
$$
      (B_i)_{i\ge1}\overset{\rm ley}{=}
       \left(\sum_{k<i} Z_k+Z_i^+\right)_{i\ge1}.
 \tag{Ventajas-directas}
$$
En particular $\mathbb E Z_1^+=\beta-2$. De hecho $\beta>2$. En una ventana de longitud fija se pueden pedir dos avances consecutivos sin marcas interiores en las dos primeras posiciones y luego dos marcas en la segunda sin marcas en la primera ni nuevos avances. Se tiene $Z_1=-1$ tras el segundo avance y cada marca en dos le envía al menos uno, con probabilidad positiva.

Para $m_i=\mathbb E Z_i$, $d_i=\mathbb E Z_i^-$ y $m_0=-1$, se obtiene el balance
$$
      \mathbb E Z_i^+=q+m_{i-1},\qquad
      m_i-m_{i-1}=q-d_i,\qquad
      m_i=-1+\sum_{k=1}^i(q-d_k).
 \tag{Balance-punta}
$$
La primera igualdad para $i=1$ es la ya probada por (Primera-ventaja). La compensación estacionaria del gradiente $i$ da $0=\mathbb E Z_{i+1}^+-\mathbb E Z_i^++m_{i-1}-m_i$, también en $i=1$ con el valor indicado. Las integrabilidades locales justifican la compensación y la inducción. No se supuso integrable el gradiente superior $U$ en la recta.

## 4. Tiempo de coincidencia desde entradas arbitrarias

Para el proceso de gradientes de §3 a tasa uno, desde cualquier entrada finita coordenada a coordenada y también desde la entrada $-\infty$ de la semilla, la ley del prefijo de largo $l$ tras una duración $t\ge1$ difiere de la estacionaria en variación total a lo sumo en
$$
                C(l+1)/\sqrt t .
 \tag{Acoplamiento-punta}
$$
En particular la estacionaria de §3 es única entre las de coordenadas finitas. La cota se refiere al mismo reloj de inserción y los mismos relojes interiores en las distintas entradas, sin dependencia de sus valores.

Fijamos el horizonte y miramos estos relojes en el sentido inverso, con las coordenadas físicas de §1. Para cada entrada de gradientes fijamos $Y_1=0$ y reconstruimos los demás $Y_i$ iniciales por las sumas de los gradientes. En el caso de la semilla los demás $Y_i$ son $-\infty$. La lista inicial del cálculo inverso es ahora
$$
       A_0=Y_1,\qquad A_i=\max(Y_i,Y_{i+1})\quad (i\ge1).
$$
Los cambios de lista de §2 siguen siendo exactos sin sumar ni quitar una unidad inicial. Así la lista $A$ equivale a premios en la pared con premios terminales dados por aquella lista inicial, que incluye el valor cero en la fila de borde. Es viable seguir el borde y todas las opciones relevantes son finitas en número a horizonte fijo.

Para recuperar $Y_i(t)$, y no sólo la lista de máximos, sea $\sigma_i$ la primera marca activa en la fila física $i$ desde el comienzo del experimento de pared, para $1\le i\le N_t$. A más tardar ocurre en la llegada de la pared a $i$. El valor $Y_i(t)$ es uno más el premio óptimo de continuación desde la fila $i$ justo después de esa marca. En efecto en el cálculo inverso se sigue la coordenada física $i$ mientras la pared está debajo. Un avance de la pared en tiempo inverso sólo desplaza el índice salvo al insertar la fila que se consulta. El último cambio que determina ese valor proviene de la primera marca activa en la fila en el sentido físico. Si fue ordinaria se aplica $1+\max(Y_k,Y_{k+1})=1+A_k$ con $k=i-N_{\sigma_i}$. Si fue la llegada del muro se aplica $1+A_0$. Equivale en tiempo físico a partir de $i$ y exigir que la primera marca cobrada consista en permanecer en esa fila.

En el suceso $T_{l+1}\le t$ todas esas primeras marcas de $1,\ldots,l+1$ se producen a tiempo y las opciones que acabamos de describir admiten continuación hasta el contacto, permaneciendo en la fila hasta la llegada del borde y siguiéndolo después. Cada trayectoria hasta la altura terminal pasa también por ese contacto, por §1. El premio de la continuación a partir de allí se suma idénticamente a cada $Y_i(t)$ con $i\le l+1$. Por tanto todo el prefijo de $l$ gradientes finales es el mismo para todas las entradas. El cambio de sentido de los relojes móviles produce la ley de pared de §1 por los incrementos independientes condicionalmente a los avances. Comparar con la entrada estacionaria y aplicar (Contacto) prueba (Acoplamiento-punta).

## 5. Límite local al alejarse de la punta

La ley de §3 satisface, para todo entero fijo $l\ge0$,
$$
 \begin{split}
     (Z_i,\ldots,Z_{i+l})&\ \xrightarrow[i\to\infty]{\rm TV}\ 
                               (U_0,U_{-1},\ldots,U_{-l}),\\
     \sup_{i\ge1}\mathbb E\exp(\lambda Z_i^-)&<\infty
                          \quad\text{para algún }\lambda>0 .
 \end{split}
 \tag{Interior-punta}
$$
La inversión del orden espacial se debe a que el índice $i$ está medido desde la última fila hacia atrás. Se trata de una convergencia local, sin una estimación de convergencia del primer momento positivo.

Fijemos precios interiores $r<p<s$ y una constante $K$ grande de modo que $1-1/K>v'(s)$. Realizamos en el tiempo $t=Ki$ el proceso directo ordinario desde la semilla con sus relojes físicos, su punta $R_t$ y, acoplada desde tiempo cero, la ley estacionaria de §3 que usa las mismas marcas en coordenadas móviles. La entrada de la segunda se toma independiente de todo ese futuro. Los relojes de las filas activas y los avances tienen las tasas independientes de §3 por la exploración directa, ya que sólo se pide al empezar en cada fila el primer anillo tras la entrada a la anterior. Los tramos de las filas activadas posteriores a esa primera marca son relojes frescos. Se puede realizar así el acoplamiento junto con todos los relojes de la recta física original.

Escribimos $k=R_t-i+1$. Con probabilidad $1-Ce^{-di}$, las filas $k-a$ con $0\le a\le l$ son positivas, su cociente por $t$ está por encima de $v'(s)$ con margen fijo y todas están por debajo de $2t$. Los gradientes de la semilla en esas filas son precisamente $Z_{i+a}(t)$ desde la entrada baja. Por orden son a lo sumo los $Z_{i+a}$ de la copia estacionaria al mismo tiempo.

### Piso por una recta corta

En las filas indicadas el gradiente de la semilla domina al de la recta de precio $s$ iniciada a tiempo cero en toda la recta, salvo excepción $Ce^{-di}$. En efecto para cualquier $b=k-a$ en la banda determinista anterior, el óptimo de la recta hacia $b-1$ parte de una fila no negativa salvo ese error. Para verificarlo se elige $s'>s$ con $[v(s')-v(s)]/(s'-s)$ estrictamente menor que la velocidad inferior de la banda. Un desplazamiento $m$ del óptimo satisface $(s'-s)m\le W_t(s')-W_t(s)$ al destino considerado. (Forma) de 01 para dos precios fijos y unión sobre $O(t)$ destinos dan la afirmación. El camino de la semilla a $b$ parte a su izquierda en sentido amplio y termina a su derecha. El intercambio de colas prueba la comparación de gradientes. El acceso de la semilla en $b$ se conoce por $b\le R_t$.

Ponemos $u=i/4$. Por (Dos-horizontes) de 07, a los mismos destinos, el gradiente de la recta de precio $s$ de duración $t$ domina al de precio $p$ de duración $u$, salvo otra excepción $Ce^{-di}$. En esa estimación el largo espacial es uno, los precios están separados y $u^2/t$ es un múltiplo fijo de $i$. Se toma la unión en la banda determinista **antes** de elegir la fila aleatoria.

### Uso de la última ventana sin sesgo de la punta

En la ventana de largo $u$ el avance de la punta tiene ley $\mathrm{Pois}(u)$ y es $\le i/2$ salvo $Ce^{-di}$. En este caso todas las filas $k-a$ están a la izquierda de $R_{t-u}$ o en ella. Dado el pasado hasta $t-u$, la punta ulterior sólo explora relojes de las filas $>R_{t-u}$. Los incrementos en la ventana de las filas $\le R_{t-u}$ quedan independientes y ordinarios aun después de conocer esa punta ulterior. Los gradientes de la recta corta hacia $k-a$ se obtienen íntegramente con éstos por dependencia unilateral.

Trasladamos $k$ a cero. En el suceso $R_t-R_{t-u}\le i/2$ tomamos los relojes de la ventana en filas hasta $k$ y completamos en espacio y en el pasado con relojes independientes. En su complemento usamos un ambiente auxiliar entero independiente. El ambiente así obtenido es ordinario. No se condicionó en el éxito de las comparaciones de rectas. En él la ley de equilibrio de precio $r$ está por debajo de la recta corta de precio $p$ en las filas consultadas salvo $Ce^{-di}$ por (Encaje) de 07. Si fuera necesario elegimos $p$ suficientemente próximo a $r$ para que su separación de velocidades quepa en ese resultado. La suma de las excepciones en (Local) para tal separación fija es $Ce^{-di}$. Esto da el piso estacionario ordinario anunciado.

En la misma ventana, para el techo, todo el semieje físico hasta $k$ de la copia estacionaria de §3 evoluciona con las marcas ordinarias sin ninguna inserción allí. En $t-u$ todos sus gradientes están por debajo de la entrada todo infinito, que también se puede emplear en ese mismo ambiente. Por orden se obtiene así el encierro conjunto
$$
       \eta_{-a}^{r}\le Z_{i+a}\le U_{-a}^{u}
                 \qquad (0\le a\le l)
 \tag{Encierro-punta}
$$
fuera de una excepción de probabilidad $Ce^{-di}$, con constantes que pueden depender de los precios y de $l$. En esta fórmula $\eta^r$ y $U^u$ se calculan en el mismo ambiente ordinario trasladado. Sólo se ha usado la independencia condicional de las marcas de la **última** ventana en las filas indicadas. El campo de la recta a tiempo $t$ en un sitio seleccionado por la punta no se supuso de ley estacionaria.

Para $r$ fijo la probabilidad de desigualdad entre los extremos del encierro en el prefijo tiene límite acotado por $\sum_{a=0}^{l}\mathbb P(\eta_{-a}^r\ne U_{-a})$, por estabilización de $U^u$ al crecer $u$. Al mandar $r\uparrow r_*$ esta suma tiende a cero por N251 §5, también para $r_*=+\infty$. La desigualdad de acoplamiento prueba la primera afirmación de (Interior-punta).

Para la segunda se fijan los precios una sola vez con $l=0$. En el éxito se usa (Gradiente) de 07. En el fallo la cota de §3 por uno más el conteo de edad $\Gamma(i,1)$ da
$$
    \mathbb E e^{2\lambda Z_i^-}
         \le e^{2\lambda}(2-e^{2\lambda})^{-i},
             \qquad 0<2\lambda<\log 2 .
$$
Por Cauchy–Schwarz alcanza tomar $\lambda$ tan pequeño que $-\log(2-e^{2\lambda})<d$. La excepción se integra sin condicionar en ella el conteo de edad. Esto concluye la prueba.

## 6. Consecuencias para la media y la pendiente

Por (Interior-punta) y truncamiento,
$$
 \begin{aligned}
        d_i&\to q,\qquad
        m_i-m_{i-1}\to0,\qquad
        \liminf_{i\to\infty} m_i\ge r_*,\\
        r_*&=\lim_{M\to\infty}\lim_{i\to\infty}
                    \mathbb E(Z_i\wedge M).
 \end{aligned}
$$
La afirmación para la media puede tener sentido extendido en el límite. En particular si $r_*=+\infty$ se tiene $m_i\to+\infty$. No he probado el recíproco. La convergencia local en variación total deja abierta la posibilidad de una parte positiva grande sobre eventos de masa pequeña.

El techo en (Encierro-punta) da $d_i\ge q_{i/4}-Ce^{-di}$, cambiando $d$ si hace falta. En el fallo se usa Cauchy–Schwarz con $(U_0^{i/4})^-\le U_0^-$, que tiene momento de orden dos por la comparación con un precio interior. Definamos
$$
      D(t)=\beta t-\mathbb E F_t
           =\int_0^t(q-q_s)\,ds.
$$
Al sumar (Balance-punta) y usar monotonía se deduce
$$
        m_i\le C+4D(i/4).
$$
En particular $m_i=o(i)$ y bajo extremo finito $m_i\le C i^{1-\gamma}$ para algún $\gamma>0$ por N251 §8. Esta última estimación permite crecimiento incluso en el caso de media de $U$ finita.

### Una comparación determinista para el sentido opuesto

Para $r=r_*<\infty$, si se dispone de
$$
           D(t)=o(\sqrt t),
 \tag{Hipótesis de pérdida}
$$
entonces
$$
                   B_j/j\to r\qquad\text{en probabilidad}.
 \tag{Pendiente-punta}
$$
En efecto, con $t=Kj^2$ se tiene $B_j=B_j(t)$ salvo $C/\sqrt K$. En la pared, tomando una entrada independiente $U$ como en N255, la ganancia $C_t^+$ de N257 es no negativa y de media $D(t)$ por invariancia de $K^1$ y la velocidad media $\beta$ del borde estacionario. Por tanto
$$
 \mathbb P\{B_j>(r+\epsilon)j\}
 \le C/\sqrt K+
      \mathbb P\left\{\sum_{a=1}^j U_a>(r+\epsilon/2)j\right\}
          + 2D(Kj^2)/(\epsilon j).
$$
Se toma $j\to\infty$ con $K$ fijo y después $K\to\infty$. El piso es el de N257 §8, que también cubre $r_*=+\infty$ en sentido extendido. Para $r$ finito (Ventajas-directas) y las colas negativas uniformes dan la misma conclusión condicional en probabilidad para $j^{-1}\sum_{i\le j} Z_i$.

## 7. Qué se paga al arrancar detrás de la última fila

En este apartado $r=r_*<\infty$ y $v=v(r)=\beta+r$. El argumento usa N251 y 01. En la orientación física directa con la misma punta de la semilla $R_t$, ponemos
$$
 \begin{split}
   L_t&=\max\{j\ge0:H_{0,t}(-j,R_t)>-\infty\},\\
   A_t&=\max_{0\le j\le L_t}
         \big\{H_{0,t}(-j,R_t)-F_t^{\to}+rj\big\}.
 \end{split}
$$
Así $L_t$ mide el ancho de orígenes **a la izquierda** de la semilla que pueden llegar exactamente a su punta, $A_t\ge0$ y
$$
        \mathbb P\{L_t\ge j\}=\mathbb P_1(T_j\le t),\qquad
        \|A_t\|_p=o(\sqrt t)\quad(1\le p<\infty).
 \tag{Por-detrás}
$$
La primera identidad se obtiene haciendo avanzar las puntas desde $-j$ y cero. La primera llega a la segunda a más tardar en $t$ exactamente cuando se puede llegar desde $-j$ a $R_t$. Hasta el encuentro sus saltos usan filas distintas y la diferencia tiene las tasas uno y uno de (Contacto).

Para la segunda, fijemos $A>1$, una tolerancia $\epsilon>0$ y un corte $s=B\sqrt t$ con $B$ grande fijo según $A,\epsilon$. Con costo en probabilidad de límite superior $Ce^{-dA^2}$ se excluyen las opciones $j>A\sqrt t$ y las trayectorias a $R_t$ que al corte estén en $k<s-A\sqrt t$. En efecto $R_t\ge t-A\sqrt t/3$ salvo ese costo. Para las opciones anteriores, la punta desde $-\lceil A\sqrt t\rceil$ en duración $t$, o la punta desde $\lfloor s-A\sqrt t\rfloor$ en duración $t-s$ respectivamente, debería haber alcanzado esa fila. Se comparan las marginales Poisson, redondeando con una unidad de holgura. Por arriba, cada $k$ de esas trayectorias es alcanzable desde cero a tiempo $s$ y $k\le s+\eta\sqrt t$ salvo $o(1)$, para cualquier $\eta>0$ fijo, por la punta más rápida desde cero.

En todo el conjunto acotado de posibilidades $j,k$ el premio del primer tramo satisface, salvo $o(1)$ simultáneo,
$$
      H_{0,s}(-j,k)\le sv-r(k+j)+\epsilon\sqrt t,
$$
por el máximo afín a precio $r$ hacia $k$ y (Forma) de 01, con $B$ fijo. Por otra parte la misma ventana de $k$ accesibles desde cero satisface
$$
      H_{0,s}(0,k)\ge sv-rk-2\epsilon\sqrt t
$$
salvo $o(1)$ simultáneo. En detalle $G(c)=\beta+r(1-c)+o(1-c)$ por el precio extremo finito. Se elige primero $B>2A$ para que en $1-A/B\le c<1$ la distancia a esa tangente sea a lo sumo $(\epsilon/A)(1-c)$. Para $k/s\in[1-A/B,1-\delta]$ se usa (Forma) con tolerancia $\epsilon/B$ y unión en la ventana, para cualquier $\delta>0$ fijo suficientemente pequeño. Para $k/s\ge1-\delta$ se usa (Accesibles) de N251 §6 con tolerancia $\epsilon/B$ y $\delta$ lo bastante pequeño para esa afirmación. Se disminuye además $\delta$ y se elige $\eta$ de modo que $|r|\max(\delta B,\eta)\le\epsilon$. No se requiere cota uniforme de (Forma) cuando las velocidades se acercan a uno.

Concatenando el segundo premio con la misma continuación hacia $R_t$ queda $A_t\le 3\epsilon\sqrt t$ en el éxito. Al tomar primero $t\to\infty$ y luego $A\to\infty$ obtenemos la convergencia en probabilidad. El orden de las elecciones es importante. El corte $B\sqrt t$ depende de $A$ y de la tolerancia, y la ventana compacta se fija después del corte.

Para los momentos, sea $V_t$ el supremo de los tiempos de visita a la fila cero de todos esos caminos desde filas $-j$ a $R_t$. Para $t\ge1$, $x\ge1$,
$$
     \mathbb P\{L_t>x\sqrt t\ \text{o}\ V_t>x\sqrt t\}
               \le C e^{-d x}.
$$
Para el primer evento se prueba con la punta desde $-\lfloor x\sqrt t\rfloor$ en $t$ y la de cero en $t$. Para el segundo basta la punta desde cero a partir de $x\sqrt t$ hasta $t$ cuando $x\sqrt t\le t$. Si hubo una visita posterior se puede permanecer hasta ella y seguir el camino. La separación de medias es $x\sqrt t$ salvo redondeos y basta Chernoff con exponente $d\min(x^2,x\sqrt t)$. Para $x\sqrt t>t$ sólo se requiere el primer ensayo, con el techo de la punta alejada frente a la fila cero o la cota de Chernoff con el mismo exponente para su exceso.

Hasta la primera visita a cero, el premio de un rival con $j\le x\sqrt t$ y $V_t\le x\sqrt t$ está acotado por el máximo con destino libre desde una de esas filas en duración $x\sqrt t$. A continuación la semilla puede usar su mismo sufijo y la corrección de precio cuesta a lo sumo $|r|x\sqrt t$. Por (Palabras) con la unión en destinos de N251 §4, el máximo de prefijo excede $C_0 x\sqrt t$ sólo con probabilidad $Ce^{-d x\sqrt t}$ tomando $C_0$ grande, aun tras la unión sobre los orígenes. Esto da una cola exponencial uniforme de $A_t/\sqrt t$ y concluye la prueba en normas.

Así, si al tiempo cero se permite además una entrada de equilibrio $U$ a la izquierda de cero, anclada en cero y sin alturas a su derecha, la ganancia de altura en $R_t$ es $o(\sqrt t)$ en primera norma. En efecto basta sumar a $A_t$ el máximo de las sumas centradas de esa entrada en $[1,L_t]$ con el orden espacial invertido. Es $o(\sqrt t)$ en media por la independencia de $L_t$, su cota de cola y la ley ergódica en primera norma con el truncamiento habitual. Esta comparación sólo permite los competidores de la izquierda. Permitir también los orígenes positivos corresponde a otra pregunta.

## 8. Un criterio suficiente para la pérdida subdifusiva

Seguimos suponiendo $r=r_*<\infty$. Con los $m_i$ de §3, la comparación anterior da
$$
   0\le D(t)\le
       \sum_{i\ge1}\mathbb P_1(T_i\le t)(m_i-r)+o(\sqrt t).
 \tag{Media-pérdida}
$$
En particular cada una de las hipótesis siguientes es suficiente para (Hipótesis de pérdida), y por tanto para (Pendiente-punta).
* Las partes positivas de los $Z_i$ estacionarios son uniformemente integrables al variar la distancia $i$.
* La media de Cesàro de los $m_i$ tiende a $r$.

La primera implica la segunda por (Interior-punta). Con la segunda, la suma en (Media-pérdida) es $o(\sqrt t)$ al escribirla como la esperanza de $\sum_{i\le L_t}(m_i-r)$ y usar la primera identidad y la cola de §7. Si sólo se conoce $\sup_i m_i<\infty$, la misma prueba da $D(t)=O(\sqrt t)$. Ninguna de estas hipótesis adicionales se ha verificado aquí.

Para probar (Media-pérdida), partimos a la izquierda de cero con el perfil de gradientes estacionario de §3, independiente de los relojes del futuro. Esto significa $h_{-j}(0)=S_j=\sum_{i=1}^j Z_i$, con $S_0=0$ y $h_b(0)=-\infty$ para $b>0$. La punta es la misma $R_t$ del experimento de semilla. Los gradientes en coordenadas móviles son estacionarios. La altura de la punta crece a tasa media $1+\mathbb E f(Z_1)=\beta$, contando el avance y las marcas ordinarias del sitio actual. Por (Caminos), (Media-directa) y (Por-detrás),
$$
    D(t)-q_t
       =\mathbb E\max_{0\le j\le L_t}
             \{S_j+H_{0,t}(-j,R_t)-F_t^{\to}\}
       \le \mathbb E\max_{0\le j\le L_t}(S_j-rj)+o(\sqrt t).
$$
Son cantidades integrables a tiempo fijo por (Balance-punta), (Interior-punta) y las colas de $L_t$.

Falta controlar el costo de cambiar el máximo por el último índice, para lo cual sólo se necesita el lado negativo de las sumas. Para $n$ determinista se tiene
$$
   \mathbb E\max_{0\le j\le n}
        \{r(n-j)-(S_n-S_j)\}=o(n).
 \tag{Sufijos}
$$
En efecto se parte $[1,n]$ en bloques de largo fijo $b$. La cantidad de la izquierda, antes de tomar media, es a lo sumo la suma de los defectos positivos $(rb-\sum Z_i)^+$ en bloques enteros más $2b(|r|+\max_{i\le n}Z_i^-)$. El último término tiene media $O_b(\log(n+1))$ por (Interior-punta). En cada bloque entero cuyo inicio tiende a infinito, la media del defecto converge a $\mathbb E(rb-\sum_{i=1}^b U_{-i})^+$ por convergencia local y las colas negativas. Así el límite superior de la izquierda dividido por $n$ es a lo sumo esta media dividida por $b$. Por ergodicidad de $U$ y su primer momento finito tiende a cero cuando $b\to\infty$. Aplicando (Sufijos) en $L_t$ independiente, con su cota de cola y $q_t\le q$, se obtiene (Media-pérdida).

El criterio es condicional. Por ejemplo, (Balance-punta) escribe $m_i$ con deudas que convergen a $q$, pero la convergencia sin tasa sumable de esas deudas no controla las sumas parciales. Además, aunque se demostrase que $m_i$ tiene un límite finito, habría que excluir pérdida de primer momento positivo para identificarlo con $r_*$. La prueba de (Por-detrás) usa el acceso de la semilla a la fila del corte porque el competidor partió detrás. El mismo razonamiento aplicado a un competidor adelantado no garantiza ese acceso.

## Versiones

Fechas locales de Santiago, con SHA-256 del archivo correspondiente.

| Fuente | Fecha | SHA-256 |
|---|---|---|
| [N257](pulso.md) | 2026-12-15 | `a83ee1c8db3a1b86ce4cbb80a193881482eab272dc78868bb22037f7ca651291` |
| [N255](../alternativas/pulso.md) | 2026-12-15 | `00009d36a05fe05a31761508ec27c8394b5a53dbc68226df0a872a294815d334` |
| [N251](../alternativas/critica_colas.md) | 2026-12-15 | `525b9b25b9283aa3a10a59b898e6a2afeb500c1b231b0a5bf4531a6fb787bd49` |
| [01](../prueba/01_modelo.md) | 2026-12-14 | `93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9` |
| [03](../prueba/03_equilibrio.md) | 2026-12-14 | `cf6eb30e13fe82ada355ad8aab736cdbeb2200438db498b3a4fe5211b926db03` |
| [06](../prueba/06_velocidad.md) | 2026-12-14 | `965f6e6cf985d7514776d2af7f53c957455f964d7be8af33efec848c178861a9` |
| [07](../prueba/07_encaje.md) | 2026-12-14 | `2bdf74abb1464766710f23e4d84746b4193f247d2a4529e364872ca897645854` |
