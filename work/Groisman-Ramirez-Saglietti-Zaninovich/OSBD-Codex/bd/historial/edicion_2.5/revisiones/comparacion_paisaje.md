# Comparación de transiciones e identificación del paisaje para BD bilateral

**Versión 1, Santiago de Chile, 15 de diciembre de 2026.** Propuesta para revisión independiente. La prueba de comparación de §§1–7 es autónoma. Los §§8–9 verifican la referencia y pasan al campo con los teoremas externos indicados. Los §§10–12 dan la aplicación a BD, el acoplamiento y las leyes de altura bajo los insumos que se explicitan allí. La hipótesis espacial de BD sigue pendiente de una verificación integrada. No se utiliza aquí un teorema de universalidad de ningún OSBD.

Revisé como posibles fallos la inversión del nivel absoluto, la extracción de observaciones borelianas con huecos largos, las restricciones de las leyes a decisiones adaptativas y la compactación de trayectorias con retornos. **No encontré una objeción sustantiva a la comparación** en el corte de §13. En esta redacción basta controlar el equilibrio de deriva cero. La respuesta a los cambios de deriva se deduce en §2. Se acorta la comprobación de tubos para la referencia usando directamente su cota uniforme en las cuatro coordenadas. Para BD se usa el descuento en el diámetro de las rutas. En el acoplamiento se registran supremos adicionales que convergen junto al campo, de modo que se puede realizar la sucesión completa con un solo paisaje.

## 1. Teorema y condiciones

Un campo $P(x,s;y,t)$ toma valores reales y es continuo en $\mathcal D=\{s<t\}$. Su ley es invariante bajo traslaciones comunes de las posiciones y bajo traslaciones comunes de las épocas. Las restricciones a intervalos de tiempo deterministas de interiores disjuntos son conjuntamente independientes. Casi seguramente, de modo simultáneo,
$$
 P(x,s;y,t)=\max_z\{P(x,s;z,u)+P(z,u;y,t)\},\qquad s<u<t .
$$
Usamos $P_t=P(\cdot,0;\cdot,t)$ y, para núcleos $C$, las acciones
$$
 Cf(y)=\sup_x\{f(x)+C(x;y)\},\qquad
 C^\top f(y)=\sup_x\{f(x)+C(y;x)\}.
$$
La acción en tiempo cero es la identidad. Los valores inactivos de una entrada son $-\infty$. Sea $\beta$ browniano bilateral de varianza 2 por unidad, anclado en cero e independiente del campo. Para cada $d>0$ escribimos
$$
 B(x;y)=d^{-1/3}P_d(d^{2/3}x;d^{2/3}y),\quad
 X_h(y)=Bh(y)-h(y),\quad X=X_\beta .
$$
Se exigen las siguientes propiedades, con constantes uniformes en los parámetros deterministas indicados.

1. Para cada $p\ge1$, $d>0$ y $a,b\in\mathbb R$,
$$
       \left\|\sup_{[a,a+1]\times[b,b+1]}
                   |B(x;y)+(x-y)^2|\right\|_p\le C_p .           \tag{P}
$$
2. Para cada $d>0$,
$$
                     B\beta-(B\beta)(0)\ \stackrel{\rm ley}=\ \beta . \tag{E}
$$
3. Para cada $0<d\le1$, cada lista finita determinista $\mathcal Y$ de centros y $D\ge1$ se puede acoplar con $B$ una familia $(\xi_y:y\in\mathcal Y)$ independientemente de $\beta$. Las subfamilias de grupos de centros a distancias entre grupos mayores que $2D$ son conjuntamente independientes. Hay variables $\widehat X(y)\in[-D,D]$ calculables con $\xi_y$ y los incrementos de $\beta$ en $[y-D,y+D]$ tales que
$$
   \mathbb P\{\widehat X(y)\ne X(y)\}\le C_jD^{-j}\quad(j>0).      \tag{T}
$$
El error es por centro. La misma lista se realiza conjuntamente, sin exigencia de compatibilidad entre listas. No se impone orden entre los acoplamientos al cambiar $D$.

**Teorema.** Para dos leyes $A,R$ que cumplen estas hipótesis, a cada $t>0$ y para cada entrada determinista $f$ real en una lista finita no vacía de puntos e inactiva fuera de ella, $A_t f$ y $R_t f$ tienen la misma ley en $C_{\rm loc}(\mathbb R)$. También hay igualdad de medidas de pares $(h,A_t h)$ y $(h,R_t h)$ con $h=z+\beta$ integrado contra $dz\,d\mathbb P$, independiente del núcleo. Cada una de esas medidas es invariante bajo $(h,k)\mapsto(-k,-h)$. Cuando $R$ es el paisaje dirigido, $A$ tiene su misma ley de campo.

La primera parte no afirma igualdad conjunta de salidas para varias entradas. El paso al campo en §9 exige una caracterización adicional. Basta además (E) para $d\le1$, pues la escala browniana da la invariancia para $P_d$ y los intervalos más largos se componen en trozos con independencia temporal.

## 2. Recortes, nivel e inclinación

A lo largo del argumento $Z$ denota un control con momentos uniformes de todo orden, que puede crecer al cambiar de línea. La uniformidad es para cada duración determinista, fuera de cualquier supremo en esa duración. Por (P), para cada ancla $(x_*,y_*)$ en las coordenadas de $B$,
$$
           |B(x;y)+(x-y)^2|
                \le Z(1+|x-x_*|+|y-y_*|)^{1/4}.                \tag{G}
$$
Se divide el residuo en cada cuadrado unitario de la malla trasladada por el peso del vértice y se suman momentos de orden $p>8$. A duración $0<t\le T$ en las coordenadas originales, con ancla en cero,
$$
   |P_t(x;y)+(x-y)^2/t|
        \le Zt^{1/3}(1+(|x|+|y|)/t^{2/3})^{1/4}
        \le C_T Z(1+|x|+|y|)^{1/4}.
$$
Análogamente $|\beta(x)|\le Z(1+|x|)^{3/4}$ por el máximo browniano en intervalos diádicos. Las acciones de los núcleos sobre perfiles continuos con crecimiento a lo sumo lineal son continuas y finitas, pues a cada compacto de destinos le basta un compacto de orígenes.

Para $h=\beta+l$ con $l$ determinista y $|l(x)-l(y)|\le K|x-y|$, aplicamos (G) en torno al destino $y$. Tras restar $h(y)$ el argumento del máximo está acotado por
$$
             -|x-y|^2+K|x-y|+Z(1+|x-y|)^{3/4}.
$$
En $x=y$ hay piso $-Z$. El radio de todos los ganadores y la corriente en módulo tienen así momentos de todo orden uniformes en $y,d$ para $K$ fijo. Restringir el radio a $L$ y truncar la corriente a $[-L,L]$ la conserva con error $C_{j,K}L^{-j}$ para todo $j>0$. Este recorte no da por sí solo independencia de regiones separadas. En tiempo original, por (E) y el valor en cero,
$$
             |P_d\beta(y)|\le Z(1+|y|)^{3/4}\qquad(0<d\le1) .    \tag{S}
$$

### 2.1. Deriva constante sin información externa sobre la corriente

Sea $C=P_t$ con $t>0$ fijo, $g=\beta$, $Y=Cg$ y $J=Y-g$. Para $u\in\mathbb R$ inclinamos por separado la entrada o la salida con las densidades
$$
          W_L(f)=\exp\{u[f(L)-f(-L)]-2Lu^2\},\qquad f=g,\ Y.
$$
Ambas tienen media uno. La primera agrega a $g$ la deriva $2u d_L(x)$, donde $d_L(x)=\max(-L,\min(L,x))$, y mantiene $C$ independiente. Bajo la segunda densidad los incrementos de $Y$ reciben esa misma deriva por (E). Basta comprobar el cambio en una partición que contenga $-L,0,L$ por cocientes de normales. Bajo la primera inclinación $J(\pm L)$ son ajustadas uniformemente en $L$ por el recorte anterior, con constantes que pueden depender de $u,t$. Si las dos son de módulo a lo sumo $M$, entonces
$$
        W_L(g)/W_L(Y)=e^{u[J(-L)-J(L)]}\le e^{2|u|M}.
$$
Sea $Y_u^\circ$ el perfil $C(\beta+2u\,{\rm id})$ reanclado en cero. Para toda prueba local continua $0\le F\le1$, aplicando el cociente a $F(Y-Y(0))$ y pasando $L\to\infty$,
$$
       \mathbb EF(Y_u^\circ)
          \le e^{2|u|M}\mathbb EF(\beta+2u\,{\rm id})+\epsilon(M),
             \qquad \epsilon(M)\to0 .                            \tag{B}
$$
La primera convergencia se ve con el mismo $\beta,C$ para todas las derivas truncadas, recortando los orígenes por (G) uniformemente en $L$ para cada compacto. En la segunda ley basta la descripción marginal de $Y-Y(0)$. El error de (B) es independiente del soporte de $F$.

Ambas leyes en (B) son estacionarias bajo traslación con reanclaje. Para la primera se usa la estacionariedad de $C$ y de los incrementos de la entrada independiente. Si $m=\mathbb EF(\beta+2u\,{\rm id})$, tomemos $F_n$ el promedio de $n$ traslaciones reancladas de $F$ en intervalos disjuntos. En el browniano son independientes. Aplicando (B) a $|F_n-m|$,
$$
           |\mathbb EF(Y_u^\circ)-m|
                \le e^{2|u|M}/\sqrt n+\epsilon(M).
$$
Tomando primero $n\to\infty$ y luego $M\to\infty$ se prueba invariancia de los incrementos de deriva $2u$. El argumento sólo ha necesitado la cota del cociente en el evento de borde y su ajuste bajo la **primera** inclinación.

Sea $m_t(u)=\mathbb E[P_t(\beta+2u\,{\rm id})](0)$. La composición y la independencia de la losa siguiente dan aditividad en $t$ para cada $u$, tras separar el valor en cero de la primera salida. Ese valor puede depender de los incrementos. Completando el cuadrado en $2ux-x^2/t$, escribimos $x=ut+t^{2/3}z$ y separamos $\beta(ut)$ de media cero. El término restante, una vez restado $u^2 t$ y dividida la altura por $t^{1/3}$, tiene máximo de primera norma uniforme por (G) en el ancla $(ut^{1/3},0)$ y el piso en $z=0$. Así $|m_t(u)-tu^2|\le C t^{1/3}$. Aplicar esto a $nt$ y usar aditividad da $m_t(u)=tu^2$. Volviendo a $B$ con deriva física $2u d^{-1/3}$ se obtiene
$$
                   \mathbb E X_{\beta+2u\,{\rm id}}(0)=u^2 .     \tag{M}
$$
Para lo que sigue bastaría esta identidad en $|u|\le1$ junto con (E). Si ambas ya se tienen, puede omitirse §2.1.

## 3. Separación a través de dos intervalos de transición

En las unidades de $B$ fijamos $d\le1$. Llamamos rápido en $L$ a un error de módulo $\le C_j L^{-j}$ para todo $j>0$. Las identidades de exponenciales con una corriente se entienden como identidades de **coeficientes formales**. Se pueden hacer todos los cálculos hasta un grado finito prefijado, usando un grado adicional al derivar. Las constantes pueden depender del grado. No se supone integrabilidad exponencial de la corriente.

### 3.1. El factor cúbico y su signo

Con $\Delta_{a,b}h=h(b)-h(a)$ pongamos
$$
 T_L(p,q)=e^{p\Delta_{-L,0}\beta+q\Delta_{0,L}\beta-L(p^2+q^2)},\qquad
 H_L(p,q;z)=\mathbb E[T_L(p,q)e^{zX(0)}].
$$
Si $L\le L'\le2L$, sustituimos en ambas expresiones la corriente por el recorte de §2 a radio $L$. El error por coeficiente es rápido por Cauchy–Schwarz, ya que cada coeficiente tiene segunda norma a lo sumo polinómica en $L$. Tras el recorte los incrementos del anillo exterior en $T_{L'}$ se integran a uno, independientemente de todo lo demás. Por suma diádica, con un último paso comparable, existe un límite formal $H$ con error rápido. Se tiene $H(p,q;0)=1$.

Para identificar $\partial_z H(u,u;0)$ usamos la función real $m_L(u)=\mathbb E[T_L(u,u)X(0)]$. A $L$ fijo puede derivarse en $|u|\le1$ por los momentos gaussianos y Hölder. Para comparar tamaños comparables se resta en ambos el máximo recortado del mismo radio menor. La expectativa de la parte recortada coincide para todo $u$. Cada derivada de la densidad, dividida por ella misma, es un polinomio en $L$ y $\Delta_{-L,L}\beta-4Lu$, normal centrada esta última bajo la ley inclinada de radio $L$. Bajo la ley correspondiente a cada radio el error de recorte tiene momentos de todo orden que decaen rápidamente, por §2 para derivas truncadas con constante de Lipschitz $\le2$. Por Cauchy–Schwarz los errores siguen siendo rápidos en todas las derivadas fijas. Sumando como antes, $m_L$ converge en cada $C^k([-1,1])$. En valores el límite es $u^2$ por (M), ya que la deriva completa da la misma ley local que la truncada. La identificación de coeficientes por derivadas en cero da $\partial_z H(u,u;0)=u^2$ formalmente.

Sea $F(p,q)=H(p,q;p-q)$. Tomemos $k=1$ o $2$ intervalos consecutivos $[x_{i-1},x_i]$ de largo $L$ con parámetros $p_i$ y $p_0=p_{k+1}=0$. Si $T$ es la inclinación de entrada normalizada en esos intervalos, la misma inclinación de la salida tiene media uno por (E). Como $B\beta=\beta+X$,
$$
      1=\mathbb E\left[T\prod_{i=0}^k e^{(p_i-p_{i+1})X(x_i)}\right].
$$
Usamos (T) a radio $D=L/8$ en toda la lista. A cada grado, la sustitución de las corrientes cuesta un error rápido, pues los factores restantes sólo cuestan potencias de $L$. Los incrementos de la inclinación que no pertenecen a los entornos de radio $D$ se integran a uno. Los entornos restantes son independientes, también sus auxiliares. Restaurando la corriente en la esperanza de cada entorno aparece $H_D(p_i,p_{i+1};p_i-p_{i+1})$ con error rápido. Llegamos a
$$
        F(0,p)F(p,0)=1,\qquad F(0,p)F(p,q)F(q,0)=1 .
$$
Por tanto $F(p,q)=J(p)/J(q)$ con $J(p)=F(p,0)$. Al derivar respecto de $p$ y poner $p=q=u$, la derivada de $H$ en su primer argumento se anula por $H(p,q;0)=1$. Resulta $J'/J=u^2$, $J(0)=1$, de donde
$$
                      F(p,q)=e^{(p^3-q^3)/3}.                    \tag{C}
$$

### 3.2. Un test arbitrario del tramo central

Sea $Y=B\beta$ y $\mathcal Y\subset[a,b]$ una lista finita que contenga $a,b$, con $a=b$ permitido. Escribimos
$$
       W=(Y(y)-Y(a))_{y\in\mathcal Y},\qquad
       U=Y(a)-\beta(a-L),\qquad V=\beta(b+L)-Y(b)
$$
y $W_0$ análogamente a $W$ con $\beta$. Para cualquier test boreliano $|\psi|\le1$ y en cada coeficiente,
$$
 \mathbb E[e^{uU+vV}\psi(W)]
    =e^{L(u^2+v^2)+(u^3-v^3)/3}\mathbb E\psi(W_0)
                        +O_j((1+|\mathcal Y|)L^{-j}).             \tag{H}
$$
La cota es uniforme aun cuando la distancia $b-a$ sea arbitrariamente grande.

En efecto por (E) la inclinación de los incrementos de salida en $[a-L,a]$ y $[b,b+L]$, normalizada y con parámetros $u,v$, no altera la media de $\psi(W)$. Si $T$ representa esa inclinación en la entrada, se obtiene
$$
 \mathbb E\psi(W_0)=\mathbb E\left[
 T e^{-uX(a-L)+vX(b+L)} e^{uX(a)-vX(b)}\psi(W)\right].
$$
Se localizan todas las corrientes a radio $L/8$, incluso las que aparecen dentro de $W$, con la lista ampliada por los dos extremos exteriores. El test sólo cambia si falla una igualdad exacta. El error por Cauchy–Schwarz está acotado por un polinomio en $L$ multiplicado por $[C_h(2+|\mathcal Y|)L^{-h}]^{1/2}$ con $h$ tan grande como se quiera. El largo del tramo central no entra en ese polinomio.

Separamos el grupo central y cada extremo exterior. El centro usa incrementos dentro de $[a-L/8,b+L/8]$, y cada extremo exterior los de su entorno de radio $L/8$. Las partes sobrantes de la inclinación se integran a uno. En la esperanza del grupo central se puede restituir la inclinación de entrada completa por independencia de las partes omitidas. Se vuelven a usar las corrientes verdaderas dentro de cada esperanza con el error indicado. El factor de los extremos es $F(0,u)F(v,0)=e^{(-u^3+v^3)/3}$ salvo error rápido. El factor central es $e^{-L(u^2+v^2)}\mathbb E[e^{uU+vV}\psi(W)]$. Despejando y absorbiendo las potencias de $L$ se obtiene (H).

### 3.3. De la igualdad de momentos con error a variación total

Para $Q\ge64$ elegimos $L=\sqrt Q$, $D=L/8$. En un acoplamiento de (T) de cualquier lista que incluya $\mathcal Y$ ponemos $\widehat Y=\beta+\widehat X$ en la malla. Consideramos la terna
$$
 \mathcal D_{a,b}=
 \left(\widehat Y(a)-\beta(a-Q),\
       (\widehat Y(y)-\widehat Y(a))_{y\in\mathcal Y},\
       \beta(b+Q)-\widehat Y(b)\right).
$$
Para cada $Q,d$ hay una misma ley de probabilidad $\rho$ para ambos campos $A,R$ y todos los tramos, tal que si $\check\rho$ es su imagen por negación,
$$
 \|\operatorname{Ley}(\mathcal D_{a,b})-
      \rho\otimes\operatorname{Ley}(W_0)\otimes\check\rho\|_{\rm TV}
          \le C_j(1+|\mathcal Y|)Q^{-j},\qquad j>0.              \tag{TV}
$$
La norma es el supremo sobre pruebas de módulo a lo sumo uno. También vale para cada proyección.

Para construir $\rho$ elijamos una de las dos leyes y en un experimento independiente tomemos $Z_1$ con la ley de $Y(0)-\beta(-L)$ en esa ley, y $Z_2$ una copia independiente de $Z_1$. Por (H) para una sola observación, el desarrollo en momentos de $Z_1$ es el de $e^{Lu^2+u^3/3}$ con error rápido. Por tanto $(Z_1,W_0,-Z_2)$ independientes satisfacen (H). La terna de (H) con $Y$ sustituida por $\widehat Y$ en la lista central también lo hace, comparándola por igualdad salvo excepción con la verdadera. Este último paso sólo usa la lista dada y no precisa compatibilidad con los auxiliares de los extremos exteriores empleados para demostrar (H).

Los dos incrementos externos de largo $Q-L$ son independientes de la terna localizada y entre sí. Agregarlos a los dos escalares equivale a convolucionar su ley con la densidad $g$ de $N(0,2(Q-L)I_2)$, conservando la coordenada central. Se hace lo mismo con la terna auxiliar y se toma $\rho=\operatorname{Ley}(Z_1)*N(0,2(Q-L))$.

Para el vector de escalares $v$ previo a la convolución, se desarrolla $g(w-v)$ en $v$ a grado $m-1$. El resto integral tiene norma $L^1(dw)$ a lo sumo $C_m Q^{-m/2}|v|^m$. Para ambas ternas $\mathbb E|v|^m\le C_m L^{m/2}$, pues los incrementos gaussianos son de orden $\sqrt L$ y las corrientes localizadas tienen momentos acotados por la corriente verdadera y $D^m C_hD^{-h}$ con $h>m$. Para cada monomio de grado $l<m$, integrar una prueba boreliana de la terna contra la derivada de $g$ deja una función del vector central de módulo $\le C_m Q^{-l/2}$. Se aplica (H) a los momentos multiplicados por esa función. El coste total es
$$
         C_m Q^{-m/4}+C_{m,k}(1+|\mathcal Y|)Q^{-k/2}.
$$
Bastan $m\ge4j$ y $k\ge2j$. En particular no se identifica una ley a partir de su serie de momentos ni se estima la regularidad de una prueba boreliana.

## 4. Una lectura que puede cambiar de perfil

Trabajamos ahora en coordenadas originales a duración $d$ pequeña. Escribimos
$$
 \ell=d^{2/3},\qquad Q=\ell^{-1/100},\qquad q=Q\ell,\qquad
 \alpha=Q\sqrt\ell,\qquad L=Q,\qquad M=L^2,\qquad
 x_0=-q\lceil L/q\rceil .
$$
Basta considerar $Q\ge64$. En la medida $dz\,d\mathbb P$ con $Y=P_d\beta$ presentamos las parejas de dos maneras. La directa es $(z+\beta,z+Y)$ y la inversa $(-z-Y,-z-\beta)$. Denotemos por $(h,h')$ la pareja presentada. Se recorta por $|h(x_0)|\le M$ y se divide la medida por $2M$. Al cambiar variable a $w=h(x_0)$ en cada realización, se obtiene $w$ uniforme en $[-M,M]$ independiente del núcleo y de $\beta$, y las fórmulas
$$
 \begin{array}{ll}
   + & (h,h')=(w+\beta-\beta(x_0),\ w+Y-\beta(x_0)),\\
   - & (h,h')=(w-Y+Y(x_0),\ w-\beta+Y(x_0)).
 \end{array}                                                       \tag{O}
$$
Las dos columnas tienen marginalmente incrementos brownianos. En ambas orientaciones se tiene $h'-h=Y-\beta$. En particular el recorte en la inversa es por el **primer** perfil presentado. Recortar siempre por la entrada original no daría (O).

Dividimos $[x_0,-x_0]$ en $N=2\lceil L/q\rceil=O(\ell^{-1})$ celdas de longitud $q$ y cada celda en $\lceil q/\ell^6\rceil$ subintervalos iguales. Hay $H=O(\ell^{-6-1/100})$ puntos de malla, incluidos los extremos. Se empieza en $h$ con el valor $w$. En cada extremo izquierdo de celda se conoce el valor del perfil actual. El observador puede detenerse, leer todos los valores de ese perfil en la celda sin cambiar de perfil, o saltar la celda conociendo sólo el valor del otro perfil en su extremo derecho y pasando a él. Las decisiones son funciones borelianas de la información ya revelada y de datos fijados de antemano.

**Lema de lectura.** Para cualquier regla de este tipo, la ley del historial con $A$ en orientación directa y con $R$ en orientación inversa difieren en variación total en menos que cualquier potencia de $\ell$, con constantes uniformes en la regla.

### 4.1. Prueba y coste de la adaptación

Comparamos ambas orientaciones con un mismo mecanismo. Mantiene el nivel inicial $w$. En cada lectura sin salto devuelve incrementos brownianos de varianza 2 dentro de la celda. En un salto de $h$ a $h'$ devuelve un incremento de ley $\rho$ en unidades de $\sqrt\ell$, y en el otro sentido uno de ley $\check\rho$. En cada operación los incrementos nuevos son independientes de lo anterior dada la instrucción. Se reconstruyen los valores absolutos por suma desde el último conocido.

Para cada orientación aplicamos (T) en **toda** la malla dividida por $\ell$, a radio $D=\sqrt Q/8$. Por escala browniana y $d^{1/3}=\sqrt\ell$, reemplazamos $Y$ por $\beta$ más la corriente localizada multiplicada por $\sqrt\ell$. En la segunda fila de (O) se reemplaza también $Y(x_0)$ dondequiera que aparezca, manteniendo fijo $w$. El cambio de ley cuesta $\le C_j H D^{-j}$. Una vez localizados, agrupamos los pasos en visitas al perfil que utiliza $Y$, dejando separados los pasos sin cambio en el perfil que utiliza $\beta$.

Una visita completa comienza cuando en $a_0-q$ se decide pasar al perfil de $Y$. Incluye ese cambio, todas las lecturas en ese perfil hasta $b_0$, y el cambio de vuelta que llega a $b_0+q$. Si el procedimiento se detiene en $b_0$, se suprime el retorno. Si se empieza en el perfil de $Y$ en la orientación inversa, se omite el salto de entrada y se toma $a_0=x_0$. Se permite $a_0=b_0$. Para extremos prefijados los datos relativos de la visita, divididos por $\sqrt\ell$, son la terna de (TV) con $a=a_0/\ell$, $b=b_0/\ell$ y la submalla entre ellos en la directa. En la inversa son sus **tres negativos**, con las mismas proyecciones si falta un salto. En esa orientación se pasa primero de $h'$ a $h$ y se retorna de $h$ a $h'$. Por tanto la referencia producto de (TV) coincide en cada caso con el mecanismo indicado, por la simetría del vector de incrementos centrales. El salto sin lectura intermedia queda incluido en $a=b$. Una visita inicial inversa que termina con un salto inmediato devuelve sólo el negativo del tercer escalar.

Para cada itinerario fijo, las siguientes partes se desacoplan.

* Antes de la visita se usa $w$, incrementos que acaban en $a_0-q$ y auxiliares con centros hasta $a_0-2q$. Al inicio inverso sólo se usa $w$.
* En ella se usan incrementos en $[a_0-q,b_0+q]$ y auxiliares con centros en $[a_0,b_0]$.
* Si hay retorno, los incrementos siguientes empiezan en $b_0+q$ y los próximos centros son $\ge b_0+2q$.

En efecto, los intervalos de incrementos tienen interiores disjuntos y $2\ell D<2q$. Los valores constantes de (O) no se reutilizan como información nueva, porque cada observación se reconstruye por diferencias. Por (T) los grupos de auxiliares son conjuntamente independientes, incluidos los de una sublista de la malla prestablecida.

Para un prefijo numérico fijo y **cada final posible** restringimos la ley de su terna por los indicadores de las decisiones que conducen a ese final. La decisión de retornar se toma antes de observar el incremento del retorno. Tras esas restricciones y la reconstrucción de niveles, la diferencia de medidas tiene norma a lo sumo la de (TV). No se divide por la probabilidad del final. Sumando sobre los finales se obtiene un núcleo de probabilidad para cada prefijo. En efecto, la lista común localizada permite calcular en un único experimento todos los finales posibles y las alternativas particionan ese experimento. En el mecanismo producto también se pueden sortear todos los incrementos por adelantado. Para ver que éstos son los núcleos correctos para el historial, se fija un itinerario, se factoriza su ley antes de introducir las restricciones por el desacoplamiento anterior y se introducen luego los indicadores de sus decisiones. Esta es exactamente la integral iterada de los núcleos sobre ese itinerario. La suma sobre itinerarios da la afirmación. Los pasos sin salto del perfil de $\beta$ son incrementos ordinarios independientes de los tramos adyacentes.

Hay a lo sumo $2(N+1)$ finales por inicio y $N+2$ operaciones agrupadas, completando con pasos inertes. Al componer núcleos de probabilidad la variación total se contrae, de modo que el coste global es a lo sumo
$$
       C_j\left[H D^{-j}+(N+2)^2(1+H)Q^{-j}\right].              \tag{Lect}
$$
Es rápido en $1/\ell$. Esta cuenta evita tanto una independencia condicionada injustificada como un coste exponencial en el número de historias.

## 5. Comparación de dos barreras

Sean $f,-g$ semicontinuas superiores con valores reales o $-\infty$, activas cada una al menos en un punto y sólo en $[-L/2,L/2]$. Sean $a,b,u,v$ independientes uniformes en cuatro intervalos fijos acotados de longitud positiva, independientes de todo lo demás. Escribamos
$$
 F(x)=f(x-a)+u,\quad G(x)=g(x-b)+v,\qquad
 K_{d,M}^\pm(P;F,G)=2M\,\mathbb P_\pm\{h\ge F,\ h'\le G\},
$$
con las leyes normalizadas de (O) a barreras fijas. La media en los desplazamientos se denota $\mathbb E_*$. Vamos a probar
$$
 \mathbb E_*|K_{d,M}^+(A;F,G)-K_{d,M}^-(R;F,G)|
                         \le C\ell^{9/5}=C d^{6/5}.               \tag{Bar}
$$
Las formas pueden depender de $d$. La cota es uniforme en sus alturas y regularidades. Por condicionamiento sirve para formas aleatorias conjuntamente independientes de los desplazamientos, la losa y la entrada. En §6 bastan funciones continuas restringidas a compactos y listas de espigas, en ambos casos con los supremos e ínfimos sobre intervalos medibles.

### 5.1. Dos contactos próximos de signo contrario

Para $x$ determinista y $J_x=[x,x+2q]$, escribamos $f_a=f(\cdot-a)$ y $S_x=\sup_{J_x} f_a$. Consideramos el suceso
$$
       S_x>-\infty,\qquad
       h(y)-h(x)\ge f_a(y)-S_x-4\alpha\quad\text{para todo }y .   \tag{Inf}
$$
Para $g_b=g(\cdot-b)$, $I_x=\inf_{J_x}g_b$, la condición opuesta es
$$
       I_x<\infty,\qquad
       h(y)-h(x)\le g_b(y)-I_x+4\alpha\quad\text{para todo }y .   \tag{Sup}
$$
Para cada $p>1$ fijo la probabilidad media de (Inf) en $a$ es a lo sumo
$$
                   C_p\alpha^2(1+L/\alpha^2)^{1/p}.             \tag{Loc}
$$

En efecto, por estacionariedad de incrementos, se integra en $z=x-a$ sobre un intervalo de longitud fija con un mismo browniano $\beta$ en coordenadas de $f$. Para cada $z$ la oscilación de $\beta$ desde $z$ en $J_z$ es $\le\alpha$ salvo probabilidad rápida en $1/\ell$, ya que $\alpha/\sqrt q=\sqrt Q$. En (Inf), en un maximizador de $f$ sobre $J_z$, el valor de $f-\beta$ está a lo sumo $5\alpha$ por debajo del máximo global. La desigualdad para todos los $y$ da el techo global $S_x-\beta(z)+4\alpha$ y el punto elegido da el piso $S_x-\beta(z)-\alpha$ en las coordenadas trasladadas.

Cubrimos el soporte por celdas cerradas de longitud $\alpha^2$, prolongando completas las celdas de los extremos. Para una celda $I$ elevamos $f-\beta$ en ella en $6\alpha$ mediante una tienda que vale esa altura en $I$, decrece linealmente hasta cero en las dos vecinas y se anula fuera de la unión $I^+$ de las tres. La modificación $\psi$ de $\beta$ tiene el signo contrario, y se le resta su valor en cero para mantener el ancla. Si $I$ contenía un punto a distancia vertical $\le5\alpha$ del máximo, todo maximizador tras el cambio pertenece a $I^+$. La energía $\int(\psi')^2$ vale $72$. El cociente de densidades para esa traslación en varianza 2 es
$$
       \exp\left\{\tfrac12\int\psi'\,d\beta
                         -\tfrac14\int(\psi')^2\right\}.
$$
Se verifica en los incrementos independientes sobre cada tramo de pendiente constante. Los puentes no cambian. Su norma $p$ es $e^{18(p-1)}$. Por Hölder la probabilidad de tener tal punto en $I$ es a lo sumo $C_p\mathbb P\{Z_0\in I^+\}^{1-1/p}$, donde $Z_0$ es el primer máximo de $f-\beta$ sin modificar, elegible por comparación de máximos en compactos. Sumando y usando el solapamiento acotado, el número medio de celdas que lo permiten es a lo sumo $C_p(1+L/\alpha^2)^{1/p}$. Para cada celda de éstas, los $z$ con $J_z$ tocándola ocupan longitud $\le\alpha^2+2q\le3\alpha^2$. Integrar en $z$ prueba (Loc), incluyendo la excepción de oscilación.

La misma cota vale para (Sup) al promediar en $b$. Para $a,b$ fijos, las dos condiciones son monótonas en sentidos opuestos como funciones de los incrementos independientes orientados desde $x$ hacia afuera en las dos ramas. En una lista finita, la probabilidad conjunta no supera el producto de las probabilidades por comparación con una copia independiente en una coordenada y luego inducción. Para pasar a todas las posiciones, por cada barrera tomamos los maximizadores deterministas de $f_a$ o $-g_b$ en los intervalos cerrados de mallas cada vez más finas, siempre que el máximo sea finito. Exigir las desigualdades sobre la unión numerable basta por continuidad de $h$ y por la elección de los puntos, incluso si la barrera tiene espigas aisladas. Se promedian después $a,b$ independientemente. Se obtiene en cada orientación
$$
            \mathbb E_{a,b}\mathbb P_\pm\{(\mathrm{Inf}),(\mathrm{Sup})\}
                \le C_p\alpha^4(1+L/\alpha^2)^{2/p}.             \tag{Dos}
$$

### 5.2. Una prueba que sólo usa el historial

Salvo probabilidad rápida en $1/\ell$, en cada par de celdas consecutivas la oscilación conjunta de las dos columnas es a lo sumo $\alpha$, y en cada subintervalo de malla la de cada perfil es a lo sumo $\ell^2$. En efecto son brownianos en incrementos, con $\alpha/\sqrt q=\sqrt Q$ y $\ell^2/\sqrt{\ell^6}=\ell^{-1}$. Para reunir las dos columnas exigimos oscilación individual $\le\alpha/4$ y en el extremo de cada celda usamos $h'-h=Y-\beta$ con normas de orden fijo $\le C_p\sqrt\ell$. El umbral $\alpha/2$ es $Q/2$ veces esa unidad. Se suma sobre la malla determinista en la ley ordinaria normalizada, sin condicionar en decisiones.

En cada subintervalo cerrado se exige que $h$ en la punta izquierda domine el supremo de $F$ y $h'$ allí no supere el ínfimo de $G$. El evento así discretizado cambia el umbral global de cada una de las dos traslaciones verticales en a lo sumo $\ell^2$ en el buen suceso. La diferencia media frente al evento continuo cuesta $\le C\ell^2$ más la excepción. Se paga por los dos umbrales globales, independientemente del tamaño de la malla.

Al entrar en $x_j$ sea $w_j$ el valor actual, de la columna que se está leyendo. Una prueba de entrada es segura en una celda si $w_j>\sup F+2\alpha$ allí. La de salida es segura si $w_j<\inf G-2\alpha$. Se consideran seguras las pruebas inactivas y las de la celda ficticia que sigue a la última. Los soportes dejan varias celdas vacías en ambos extremos para $\ell$ pequeño.

1. Si la prueba de la otra columna en la celda siguiente es segura, se lee la columna actual en la celda presente y se verifica en ella la prueba de malla pertinente. Se rechaza en caso de fallo. Si pasa, se sigue en la misma columna.
2. De lo contrario se exige seguridad de la columna actual en la celda presente y en la siguiente. Si falta, se rechaza. Si se cumple, se salta la presente y se observa la otra columna en el extremo derecho.
3. Se acepta al llegar al final sin rechazo.

La otra columna está ya certificada en la celda presente al comenzar cada operación. Inicialmente lo está por vacío. En el primer caso se certifica para la siguiente celda. En el segundo se certifica la columna abandonada para las dos celdas. Por las buenas oscilaciones una aceptación implica el evento de malla.

Supongamos ahora que se cumplen las restricciones continuas y las de malla, con buenas oscilaciones. Un rechazo sólo puede darse en el segundo caso. En $x=x_j$ hubo falta de seguridad de ambos signos en $J_x$, luego $S_x,I_x$ son finitos y
$$
         I_x+v-2\alpha\le w_j\le S_x+u+2\alpha,\qquad
                         |w_j-h(x)|\le\alpha .
$$
Evaluando en un máximo de $F$ y un mínimo de $G$ en $J_x$ y usando también las dos desigualdades anteriores, se tiene
$$
 \begin{aligned}
      h(x)-S_x-3\alpha &\le u\le h(x)-S_x+\alpha,\\
      h(x)-I_x-\alpha &\le v\le h(x)-I_x+3\alpha .
 \end{aligned}
$$
Además $h\ge F$ y $h\le G+\alpha$ sobre los respectivos soportes, lo que implica (Inf),(Sup). Se pueden eliminar las decisiones anteriores y la segunda columna en estas condiciones necesarias. Dadas $a,b,h$, los dos intervalos verticales ya están determinados. Por (Dos) e independencia de $u,v$, el coste de rechazo por celda es $\le C_p\alpha^6(1+L/\alpha^2)^{2/p}$.

Comparamos las dos aceptaciones por el lema de lectura, sumamos errores en ambas orientaciones y restituimos la masa $2M$. Obtenemos la cota
$$
 C_p M[\ell^2+N\alpha^6(1+L/\alpha^2)^{2/p}]
               +\text{error rápido en }1/\ell.
$$
Para $p=50$ el primer exponente es $2-2/100=1.98$ y el segundo es al menos $2-8/100-2/50=1.88$ ya que $L/\alpha^2\le\ell^{-1}$. Esto prueba (Bar) con holgura.

## 6. Sustitución a tiempos pequeños e inversión

Sea $\mu$ la medida de $z+\beta$ con $dz$ de Lebesgue. Para $T>0$ y $f,-g$ reales en listas finitas no vacías, inactivas fuera de ellas, sea
$$
 \begin{aligned}
 K_T(P;f,g)
 &=\int\mu(dh)\,\mathbf1_{\{h\ge f\}}\mathbb P(P_T h\le g)\\
 &=\mathbb E\left[\inf_y\{g(y)-P_T\beta(y)\}
                        -\sup_x\{f(x)-\beta(x)\}\right]_+ .
 \end{aligned}                                                    \tag{I}
$$
La segunda línea integra la longitud del intervalo vertical admisible. La parte positiva se toma antes del promedio. Se tienen momentos finitos de los umbrales por §2. Escribimos $K_T^+$ para $K_T$ y $K_T^-$ para su expresión con la presentación inversa y sin recorte. Para barreras como las que siguen se usan los equivalentes
$$
 \begin{aligned}
 K_T^+(P;F,G)&=\mathbb E\mu\{h\ge F,\ h\le-P_T^\top(-G)\},\\
 K_T^-(P;F,G)&=K_T(P;-G,-F)
              =\mathbb E\mu\{h\ge P_T^\top F,\ h\le G\}.
 \end{aligned}                                                    \tag{Inv}
$$
Para la primera basta abrir el supremo de $P_T h$. En la segunda, en la presentación inversa ponemos $h=-z-\beta$. La condición $-P_T(-h)\ge F$ equivale a $h(x)\ge F(y)+P_T(x;y)$ para todo $x,y$. Sólo se usa que $h$ y $-h$ tienen la misma medida $\mu$. No se está presuponiendo inversión de la transición.

Tomamos $A,R$ independientes y
$$
       J(s)=\mathbb E\mu\{h\ge R_s^\top f,\ h\le -A_{T-s}^\top(-g)\},
                          \qquad 0\le s\le T.
$$
Así $J(0)=K_T(A;f,g)$ y $J(T)=K_T(R;-g,-f)$. Para $0\le s\le T-d$ sean
$$
                    F=R_s^\top f,\qquad G=-A_{T-s-d}^\top(-g).
$$
En un núcleo compuesto traspuesto actúa primero el tramo final. Al separar el tramo inicial de duración $d$ en $A_{T-s}$ y en $R_{s+d}$, por independencia en tiempo, traslación temporal e (Inv),
$$
 J(s)-J(s+d)=\mathbb E\{K_d^+(A;F,G)-K_d^-(R;F,G)\}.            \tag{Paso}
$$
Los campos que dan las formas son independientes entre sí y de la pareja sobre la que se evalúa cada $K_d^\pm$.

Apliquemos a las listas $f,g$ los cuatro desplazamientos independientes de §5 y denotemos por $J_*$ la expresión correspondiente. Para cada elección de los parámetros, las dos formas exteriores tienen la misma ley que las traslaciones de $F,G$ por los parámetros respectivos, por estacionariedad espacial y adición de constantes, independientemente una de otra. Se puede por tanto integrar la diferencia de (Paso) partiendo de las formas sin trasladar y haciendo después los desplazamientos. No hace falta una realización que funcione para todos los desplazamientos a la vez.

Se recortan las formas a $[-L/2,L/2]$ **antes** de trasladarlas, con valor inactivo fuera, y se limita $|h(x_0)|\le M$ en la primera columna presentada. Comprobamos que ambos costes son rápidos en $1/\ell$, uniformemente en cada $s$ determinista. Por §2 las formas trasladadas cumplen
$$
         F_*(x),\ -G_*(x)
           \le Z(1+|x|)^{1/4}-T^{-1}(|x|-C)_+^2 .
$$
Cada una tiene valor al menos $-Z$ en un punto de su lista inicial trasladada usando la diagonal. Esos puntos se conservan en el recorte para $\ell$ pequeño. A duración cero sirven las propias espigas. Las constantes pueden depender de los datos fijos y los intervalos de desplazamiento, pero no de $s,d$. Por los dos puntos y (S), en ambas orientaciones el evento de las barreras aun recortadas espacialmente obliga a $|z|\le Z$ con un control independiente de $z$. El argumento sin losa central prueba también la finitud de $J(s)$.

Si la suma de los controles es $\le L^{1/2}$, la parábola domina $C L^{1/2}(1+|x|)^{3/4}$ para $|x|\ge L/2-C$ y $L$ grande. En todo el intervalo admisible se cumplen entonces las restricciones omitidas y $|h(x_0)|\le C L^{5/4}<M$. En el complemento la pérdida media es $\le2\mathbb E[Z\mathbf1_{\{Z>L^{1/2}\}}]$, rápida por los momentos arbitrariamente altos. Estas verificaciones incluyen $s=0$ y $s=T-d$.

Por Jensen en las formas, (Bar) aplicada condicionalmente en ellas y los dos recortes,
$$
             \sup_{0\le s\le T-d}\mathbb E_*
                    |J_*(s)-J_*(s+d)|\le C d^{6/5}.
$$
El supremo está fuera de la esperanza. Sumamos con $d=T/n$ y los mismos desplazamientos a lo largo de la partición. Resulta
$$
  \mathbb E_*|K_T(A;f_*,g_*)-K_T(R;-g_*,-f_*)|
                       \le C T d^{1/5}\longrightarrow0 .
$$
El miembro izquierdo no depende de $n$. Por (I) es continua la diferencia dentro del módulo como función de los cuatro parámetros, usando continuidad de los perfiles y dominación integrable en compactos. Escogiendo intervalos que contengan cero en el interior obtenemos $K_T(A;f,g)=K_T(R;-g,-f)$.

## 7. Recuperar la transición de cada entrada

Llamemos $\nu_P$ a la medida de $(h,P_T h)$ con $h$ de medida $\mu$, independiente de $P$, e $\iota(h,k)=(-k,-h)$. La última identidad dice que $\nu_A$ e $\iota_\#\nu_R$ coinciden en los rectángulos $\{h\ge f,\ k\le g\}$. Ambas son finitas en $D_n=\{h(0)\ge-n,\ k(0)\le n\}$ por (I), pues $D_n$ es invariante por $\iota$. Al intersecar con $D_n$, los rectángulos de puntos y niveles racionales incluyen $D_n$, son estables por intersección y generan la traza boreliana de los pares continuos. Por unicidad de medidas finitas y unión creciente se tiene $\nu_A=\iota_\#\nu_R$. Comparando dos copias independientes de $R$ obtenemos $\nu_R=\iota_\#\nu_R$, y por tanto $\nu_A=\nu_R$. Esto prueba también la inversión con nivel absoluto. En particular, para todo test boreliano no negativo $\Psi$,
$$
       \int\mu(dh)\,\mathbb E\Psi(h,P_T h)
         =\int\mu(dk)\,\mathbb E\Psi(-P_T(-k),k),\qquad P=A,R .
$$

Sea $\mathcal C_*$ el espacio de funciones continuas con $h(x)/(1+|x|)\to0$ en ambos extremos y norma $\sup_x |h(x)|/(1+|x|)$. Es isométrico a $C_0(\mathbb R)$ por la división indicada, es separable y sus borelianos los generan las evaluaciones racionales. La medida $\mu$ está soportada allí y toda bola abierta tiene masa positiva y finita. La finitud se deduce de la evaluación en cero. Para la positividad, fijados centro $h_*$ y radio $\epsilon$, tomamos $D$ grande con $|h_*(x)|\le(\epsilon/8)(1+|x|)$ para $|x|\ge D$. En $[-D,D]$ hay masa positiva de aproximación uniforme dentro de $\epsilon/8$ por aproximación poligonal, densidades positivas para nivel e incrementos y puentes brownianos pequeños en una malla fina. Los incrementos desde los extremos hacia el exterior son independientes de los interiores y se mantienen acotados en módulo por $(\epsilon/4)(1+|x|)$ con probabilidad tendiente a uno al crecer $D$, por el máximo browniano diádico. Es suficiente para la bola.

Por §2 la acción es continua de $\mathcal C_*$ en $C_{\rm loc}$, pues una bola de entradas y un compacto de destinos admiten para cada realización un compacto común de orígenes mediante el competidor en cero y la parábola. Para una prueba de salida continua acotada, promediamos en cualquier bola de entradas y dividimos por su masa. Las medias coinciden por la igualdad de pares. Al reducir el radio a cero se obtiene igualdad de leyes de salida para cada entrada de $\mathcal C_*$. Para una lista de posiciones $x_i$ y premios $f_i$ tomemos
$$
         h_m(x)=\max\{-m,\max_i(f_i-m|x-x_i|)\}.
$$
Son continuas acotadas decrecientes a la entrada singular $f$. Los ganadores a cada destino quedan en un compacto independiente de $m$ por comparación superior con $h_1$ e inferior con un punto activo. En una subsucesión convergente de ganadores se compara primero con $h_j$ fijo y luego se envía $j\to\infty$. Así la salida decrece a $P_T f$. Como el límite es continuo, la convergencia es uniforme en compactos. Concluimos
$$
              A_T f\ \stackrel{\rm ley}=\ R_T f
                         \quad\text{en } C_{\rm loc}.             \tag{Trans}
$$

## 8. Comprobación autónoma de la referencia

### 8.1. Ley, geometría y equilibrio

Usamos [Dauvergne, Ortmann y Virág, *The directed landscape*, versión 7](https://arxiv.org/pdf/1812.00309v7#page=53), en adelante DOV. Tomamos $R=\mathcal L$. La definición 10.1 y el teorema 10.9 dan el campo continuo, independencia de los núcleos en intervalos disjuntos y composición simultánea. Los bordes compartidos se recuperan por continuidad desde intervalos separados. Para la independencia de restricciones enteras, subdividimos en los tiempos de cualquier lista finita de consultas interiores. Cada núcleo se recupera componiendo sobre la partición, con supremos racionales por continuidad. Se concluye por separabilidad. El lema 10.2 proporciona traslaciones, escala, inversión espacio-temporal y cizalla. En particular $B$ tiene la ley de $\mathcal L_1$ y el residuo de duración uno $B(x;y)+(x-y)^2$ es estacionario bajo traslaciones independientes de sus dos argumentos.

Para uso aquí y en §11, por la [proposición 10.6 de DOV](https://arxiv.org/pdf/1812.00309v7#page=58) en la caja $[-m,m]^4$, $m\ge2$, hay $C_m$ con $\mathbb P(C_m>l)\le C m^{12}e^{-cl^{3/2}}$ y
$$
 \left|\mathcal L(x,s;y,t)+\frac{(x-y)^2}{t-s}\right|
       \le C_m(t-s)^{1/3}\log^{4/3}\frac{4m}{t-s}.                \tag{DOV}
$$
La convención de signo del residuo es la de la proposición 10.5. En una caja fija para la duración uno, esto y las simetrías dan (P).

Para (E) usamos [Busani, Seppäläinen y Sorensen, *The stationary horizon and semi-infinite geodesics in the directed landscape*, versión 8, §§2.3–2.4 y teorema 2.1](https://arxiv.org/pdf/2203.13242v8#page=7). Tomamos el horizonte independiente de la losa y su componente de índice cero. La componente es un browniano bilateral con desviación típica $\sqrt{2}$ a distancia uno, anclado sin deriva, y el teorema de invariancia devuelve esa misma ley tras el supremo con $\mathcal L$ y el reanclaje. La ley del nivel en el origen no forma parte del enunciado que usamos. El cálculo de §2.1 proporciona (M).

### 8.2. Tubos de la referencia con cinco premios

La escala reduce a $d=1$. Necesitamos el [teorema 1.5 de DOV](https://arxiv.org/pdf/1812.00309v7#page=7), equivalente a la aproximación de su §11. En última pasada browniana, el punto $(x,s)$ representa posición horizontal $s+2xn^{-1/3}$ y fila $-\lfloor ns\rfloor$. Del premio entre $(x,s)$ e $(y,t)$ se resta $2(t-s)\sqrt n+2(y-x)n^{1/6}$ y se multiplica por $n^{1/6}$. Denotemos el resultado por $P_n$. Hay acoplamiento con el paisaje en que las diferencias uniformes en cada compacto de $\mathcal D$ tienden a cero en probabilidad. Todos los pares de cada compacto son accesibles para $n$ grande. Esta aproximación concierne a los premios y basta para esta construcción.

Fijemos $D\ge4$ y destino $y$. Tomemos $I=[y-D/4,y+D/4]$, $E=\{z:D\le |z-y|\le D+1\}$. Un camino de última pasada entre $(x,0)$ e $(y,1)$ se recorre por sus tramos horizontales y por todas las filas de cada salto vertical, incluyendo los pagos nulos intermedios. En una posición horizontal $a$ de la fila $i$ escribimos
$$
                    u=-i/n,\qquad z=(i+na)/(2n^{2/3}).
$$
El punto $(z,u)$ devuelve exactamente $(a,i)$. Entre filas contiguas el salto en $z$ tiene tamaño $1/(2n^{2/3})$. Así, si un óptimo con $x\in I$ sale de $|z-y|\le D$, pasa por algún $(z,u)$ con $z\in E$, $0\le u\le1$. Se prolonga con dos óptimos, desde $(x,-1)$ hasta $(x,0)$ y desde $(y,1)$ hasta $(y,2)$. Al cortar en la visita y mayorar las dos partes por sus óptimos se tiene
$$
 \begin{aligned}
  P_n(x,-1;z,u)+P_n(z,u;y,2)
  -P_n(x,-1;x,0)-P_n(x,0;y,1)-P_n(y,1;y,2)\ge0 .              \tag{Cinco}
 \end{aligned}
$$
La concatenación suma incrementos contiguos aun si se subdivide la misma fila. Los centros afines son aditivos. Todas las duraciones de (Cinco) están entre uno y dos.

En el paisaje, la pérdida parabólica de la expresión satisface
$$
   \tfrac12[(z-x)^2+(z-y)^2]-(x-y)^2\ge23D^2/32 .
$$
Tras trasladar $y$ a cero aplicamos (DOV) con $m=D+2$. El máximo de los cinco residuos en todos los puntos pertinentes es a lo sumo $C C_m\log^{4/3}(4m)$. De aquí que el máximo de la expresión de (Cinco) en el paisaje sea no negativo con probabilidad $\le C_jD^{-j}$ para cada $j>0$. Fijados $D,y$, el funcional máximo es continuo en los cinco compactos, por lo que el límite superior de la probabilidad de salida en la aproximación tiene la misma cota. Basta permitir error $\epsilon$ en cada término y hacer $\epsilon\downarrow0$. Se ha evitado tanto un control de las geodésicas prelímites como una evaluación del límite en duración nula.

Para cada destino de la lista guardamos los incrementos del ambiente original en el intervalo determinista $|z-y|\le D$ de cada fila desde $0$ hasta $-n$. Integramos esos incrementos y otros privados independientes en el complemento, anclando cada fila en cero. Se usan incrementos, porque los valores absolutos de la fila compartirían ruido de fuera del intervalo. Las demás filas son privadas. Cada copia tiene la misma ley y se prolonga usando en las filas de borde $0,-n$ las filas completas de esa copia. Para grupos de destinos separados por más de $2D$ las copias son independientes. Aplicando (Cinco) marginalmente en el original y en la copia, salvo el error indicado, las secciones coinciden en todo $I$ ya que allí los máximos de ambos ambientes se realizan dentro del tubo guardado.

Extraemos una ley límite conjunta del original y las copias sobre una red numerable densa de pares que incluya en cada sección una red densa de $I$. Basta el ajuste de las marginales y asignar valores finitos auxiliares si un par todavía no es accesible. Las marginales continuas determinan sus extensiones y las independencias de grupos se conservan por convergencia de leyes producto. Por Portmanteau en el cerrado de igualdad en la red y luego continuidad, se obtiene, por destino y en el mismo acoplamiento para la lista,
$$
    \mathbb P\{B^{[y]}(x;y)=B(x;y)\ \text{para todo }x\in I\}
                       \ge1-C_jD^{-j}.
$$
El acoplamiento se toma independiente de $\beta$. Con $\xi_y$ la sección de la copia, calculamos la corriente restringiendo a $I$ los orígenes y truncándola a $[-D,D]$. El recorte de §2 y la igualdad de secciones dan (T). Para $D$ acotado basta la variable cero con constantes mayores.

## 9. De las transiciones al campo

Aplicamos [Dauvergne y Zhang, *Characterization of the directed landscape from the KPZ fixed point*, versión 3, teorema 1.3](https://arxiv.org/pdf/2412.13032v3#page=5), en sus convenciones de [(2) y (6)](https://arxiv.org/pdf/2412.13032v3#page=4). Para $s\le t$ racionales tomamos los operadores $K_{s,t}$ de $A$, con identidad si coinciden los tiempos, en todas las entradas de soporte activo racional finito no vacío y alturas racionales. Las imágenes son semicontinuas superiores, no idénticamente inactivas y con límite superior del cociente por $x^2$ en ambos infinitos a lo sumo cero por (G), o por la propia entrada a duración cero. El operador es medible en las restricciones del campo, usando la lista de entradas numerable y la continuidad de las salidas a duración positiva.

* Por (Trans) y estacionariedad temporal, para cada entrada y par de tiempos su marginal es la del punto fijo KPZ por la representación variacional (6).
* Los operadores de intervalos disjuntos son conjuntamente independientes.
* Para $s\le u<t$, $g\le K_{s,u} f$ implica $K_{u,t}g\le K_{s,t}f$ por orden y composición. Se incluye $u=s$.
* La acción conmuta con la adición de toda constante racional.

El teorema representa simultáneamente estos operadores por un mismo paisaje dirigido. Aplicándolo a una sola espiga de altura cero se recuperan los valores de $A$ en cada cuádrupla racional con tiempos ordenados. La continuidad identifica entonces la ley sobre $C_{\rm loc}(\mathcal D)$. Queda demostrado el teorema de §1. La hipótesis de marginales del teorema 1.3 cubre todas las entradas finitas racionales, por lo que una verificación de las leyes de altura de una sola semilla o del plano no la reemplaza.

## 10. Aplicación al modelo bilateral

### 10.1. Datos suficientes y normalización

En $\mathbb Z$ cada columna $i$ tiene un Poisson ordinario de tasa uno, independiente de los demás, que al sonar sólo actualiza $h_i$ a $\max(h_{i-1},h_i+1,h_{i+1})$. Un camino de semilla usa una permanencia de pago uno o un salto unitario de pago cero al sonar el destino. Puede omitir marcas y volver a las mismas columnas. $H_{s,t}(i,j)$ es el premio máximo en $(s,t]$, con valor $-\infty$ sin acceso. Se usa $H^+=\max(0,H)$ al interpolar. Las pendientes son medias de $h_{i-1}-h_i$, con entrada de equilibrio anclada en cero e independiente de los relojes futuros.

Se utilizan de BD [001] §1, [007] §§1–2, [088] §§1 y 6, [089] §§1–2 y [091] §§1–6, con versiones de §13. Fijemos tiempos deterministas $T\to\infty$ y precios deterministas $r=r_T$ en un compacto interior, con $c=v'(r)$ y unidades de (620)
$$
 B=B_T=1/h_T,\qquad U(r,h)=v'(r+h)-v'(r-h),\qquad
 T h_T^2 U(r,h_T)=1,\qquad R_T=B_T^2 .
$$
La letra $B$ desde aquí indica la unidad de altura de BD. Para evitar una dependencia oculta en la identificación, enumeramos exactamente los dos límites que bastan además de las notas citadas,
$$
 \begin{aligned}
 Q_T(z)&=\frac T{B_T}\{v(r+z/B_T)-v(r)-cz/B_T\}
           \longrightarrow z^2/4 &&\text{en } C^1_{\rm loc},\\
 f_T(i/R_T)&=\frac{h_i(0)-h_0(0)+ri}{B_T}
           \Longrightarrow\sqrt\chi\,W &&\text{en } C_{\rm loc},
                           \qquad 0<\chi<\infty .
 \end{aligned}                                                     \tag{BD}
$$
$W$ es browniano bilateral estándar y la segunda línea emplea interpolación lineal. La primera se deduce de $v''(r)=\lambda>0$ finita a precio fijo por (620) y Taylor de $v'$, o de curvatura positiva continua localmente uniforme a precios móviles. La ruta alternativa de *ruta_paisaje.md* §7 propone deducir la primera de la segunda sin curvatura clásica. Aquí la comparación es independiente de esa propuesta.

Pongamos
$$
 b=(\chi/2)^{1/3},\qquad a=b^2,\qquad D_T=aB_T,\quad L_T=b R_T ,
$$
$$
 i=\lfloor cTs+L_T x\rfloor,\qquad j=\lfloor cTt+L_T y\rfloor,\qquad
 A_T(x,s;y,t)=\frac{H_{Ts,Tt}(i,j)+r(j-i)-T(t-s)v(r)}{D_T}.
                                                                    \tag{Campo}
$$
Se han impuesto $\chi b/a^2=2$ y $b^2/a=1$. En la situación de curvatura clásica $B_T\sim(2\lambda T)^{1/3}$ y se puede reemplazar $D_T,L_T$ por $\sigma T^{1/3},\rho T^{2/3}$ con
$$
                 \sigma^3=\lambda\chi^2/2,\qquad
                 \rho=2\sigma^2/\chi,\qquad \rho^2=2\sigma\lambda.
$$
También se admiten $\chi_T$ acotados por arriba y separados de cero usando los factores correspondientes y tomando subsucesiones de coeficientes convergentes en (BD).

### 10.2. Verificación de las hipótesis

Las interpolaciones de (Campo) están ajustadas por (657) y el cambio de unidades por factores acotados con sus inversos. Usamos la malla de paso $1/T$ en las coordenadas de 091 §5 con interpolación multilineal y se reparametriza. Cambiar a pisos enteros cuesta una fila, despreciable por el mismo módulo. En cada compacto de $\mathcal D$ hay acceso simultáneo y aproximación uniforme del crudo por la interpolación, salvo error tendiente a cero en probabilidad. Sea $A$ un límite. Por 091 §§5–6 tiene las propiedades geométricas de §1. La independencia de restricciones se obtiene de listas de lecturas crudas en intervalos deterministas antes de interpolar.

Para $d>0$ fijo y $z$ acotado, $l=B_{dT}(r+z/B_T)/B_T$ satisface
$$
             d\,l^{-2}[Q_T'(z+1/l)-Q_T'(z-1/l)]=1.
$$
Probando dos valores fijos a ambos lados de $d^{1/3}$, por (BD) y monotonía se obtiene $l\to d^{1/3}$ uniformemente en $z$ del compacto fijado. Para $S=dT$ resulta $Q_S(u)=d(B_T/B_S)Q_T(uB_T/B_S)\to u^2/4$ en $C^1_{\rm loc}$, manteniendo el mismo $r$. Así el campo en unidades de $S$ converge a $d^{-1/3}A(d^{2/3}x,ds;d^{2/3}y,dt)$. No se ha supuesto autosimilitud del candidato.

En un cuadrado $x=x_*+x_0,\ y=y_*+y_0$ con $0\le x_0,y_0\le1$, pongamos $m=y_*-x_*$, $z=2bm$, $\widehat r=r+z/B_S$. En la sección de $0$ a $1$ a escala $S$ se cumple
$$
 \begin{aligned}
    (j-i-Sv'(\widehat r))/R_S
          &=b(m+y_0-x_0)-Q_S'(z)+o(1)
             =b(y_0-x_0)+o(1),\\
   \frac{S[v(\widehat r)-v(r)]-(\widehat r-r)(j-i)}{aB_S}
          &=a^{-1}[Q_S(z)-zb(m+y_0-x_0)]+o(1)\\
          &=-m^2-2m(y_0-x_0)+o(1).
 \end{aligned}
$$
El cambio de centro más $(x-y)^2$ deja $(y_0-x_0)^2+o(1)$. Con el centro $\widehat r$ las ventanas son acotadas en sus propias unidades, con cota final independiente de $x_*,y_*,d$. Por (622) en un vértice y (625) en ambas variables, el supremo en la ventana del módulo centrado con piso es $O(B_S)$ en cada norma fija. En la malla de mitades sucesivas en dos dimensiones basta sumar $C_p B_S 2^{(2/p-1/2)n}$ a orden $p>4$ hasta llegar a filas individuales. El acceso y el paso de momentos truncados en el límite dan (P). El cuadrado y la duración se fijan antes del límite, las constantes obtenidas después son uniformes.

Para (E) iniciamos el equilibrio de precio $r$ y escribimos la entrada en $x_i=i/(bR_S)$ con divisor $aB_S$ y suma $ri$ en el numerador. Por (BD) y escala browniana converge a $\beta$, conjuntamente con el núcleo independiente, usando las lecturas crudas en una lista densa. La salida en $j=\lfloor cS+bR_S y\rfloor$ con centro $+rj-Sv(r)$ y el mismo divisor es el máximo de la entrada y el núcleo crudo **sumados** sobre $i$. Por (609) a paso $1/B_S$, en una lista fija de destinos todos los orígenes ganadores quedan en un compacto salvo probabilidad arbitrariamente pequeña. Se pasa al máximo continuo en el recorte por convergencia local, y se quita luego por (G). Los incrementos finales tienen la misma ley que los iniciales trasladados, por el equilibrio de 007, salvo el efecto de redondear una fila absorbido por (607). Por continuidad se tiene (E). Los precios auxiliares en la prueba de (P) no requieren perfiles estacionarios de esas pendientes en (BD).

Para (T) en la misma escala $S$ guardamos en la copia del destino $y$ las marcas de
$$
             0<w\le S,\qquad |(i-cw)/(bR_S)-y|\le D
$$
y suplimos el resto con relojes privados independientes. Los grupos separados son independientes por disjunción de las regiones guardadas. Para $x\in I_y=[y-D^{1/3},y+D^{1/3}]$, si un óptimo hacia $y$ sale del tubo, su diámetro en unidades de 091 es $\ge bD-O(1/R_S)$. Al anclar (655) en el destino el premio en unidades de $aB_S$ vale a lo sumo $CZ-kD$ con $k>0$. Por tanto la probabilidad de alguna salida con premio $\ge-kD/2$ es $\le C_jD^{-j}$. Por (G) anclado en $(y,y)$ el mínimo de los premios **del límite** en esa ventana es $\ge-D^{2/3}-Z(1+D^{1/3})^{1/4}$. La probabilidad de que caiga bajo $-kD/3$ tiene la misma cota rápida. Para el mínimo crudo y umbral $-kD/2$ esto vale en límite superior por la aproximación uniforme y Portmanteau, a $D,y$ fijos.

Al aplicar estas cotas en ambos ambientes todos los máximos coinciden en la ventana salvo el error anunciado. El premio de una trayectoria interior está determinado por marcas interiores, incluidos saltos al sonar el destino y retornos con los mismos relojes. El diámetro cuenta ambas caras de cada salto. La coincidencia se pasa al límite como en §8.2, y (G) permite recortar la corriente con entrada browniana independiente a radio $D^{1/3}$ con error rápido en $D$. Usar un radio proporcional a $D$ en el piso habría dejado una pérdida cuadrática frente al descuento lineal de (655).

Por §§1–9 se identifica toda ley límite. Las interpolaciones de (Campo) convergen en $C_{\rm loc}(\mathcal D)$ al paisaje dirigido. La afirmación es localmente uniforme en precios si (BD) vale a lo largo de todas las sucesiones correspondientes en el compacto. Esta uniformidad compara las leyes para cada elección determinista. No afirma convergencia conjunta de todas las velocidades de una misma muestra.

## 11. Un solo acoplamiento para alturas y caminos

Damos una versión para cualquier sucesión determinista de experimentos que cumpla §10. La convergencia de los campos se realiza casi seguramente, localmente uniforme. El mismo acoplamiento permite pasar a caminos entre extremos variables y a orígenes libres en las entradas plana, afín y de equilibrio. La ley de cada experimento discreto se conserva. No se exige que los experimentos de escalas distintas sean independientes entre sí.

### 11.1. Registros para no perder las puntas lejanas

Para cada entero $m\ge2$ usemos cajas de las cuatro coordenadas de módulo a lo sumo $m$ y duración $t-s\ge1/m$. Registramos la interpolación completa de (Campo) y los errores uniformes en esas cajas frente al crudo, asignando $+\infty$ en fallo de acceso. Por (657) los errores convergen a cero en probabilidad. Usamos los reales extendidos compactificados.

Registramos además para cada $m$ los dos supremos
$$
 \begin{aligned}
   Z^1_{T,m}&=\sup\{A_T(x,s;y,t)+k_m|x|:
                  |s|,|t|,|y|\le m,\ t-s\ge1/m,\ x\in\mathbb R\},\\
   Z^2_{T,m}&=\sup\{A_T(x,s;y,t)+k_m|y|:
                  |s|,|t|,|x|\le m,\ t-s\ge1/m,\ y\in\mathbb R\}.
 \end{aligned}                                                     \tag{Z}
$$
Aquí $k_m>0$ es suficientemente pequeño y **se conserva $-\infty$** sin acceso. Por (655) en una losa que contenga $[-mT,mT]$, en unidades de $T$, anclada en la punta acotada, se tiene en el primer dominio
$$
                     A_T(x,s;y,t)\le V_{T,m}-2k_m|x|
$$
y análogamente en el segundo. Los $V_{T,m}$ tienen momentos de todo orden uniformes para $m$ fijo. En efecto el diámetro en unidades de 091 domina $b|x-y|-2/R_T$, la duración relativa está acotada y los factores de escala están controlados. El término $\pm r(j-i)$ es parte del premio corregido y no se estima por separado.

Estos registros pueden tomarse medibles. Por ejemplo se pueden usar sólo cuádruplas racionales de los dominios abiertos de módulo $<m$ y duración $>1/m$, para los supremos y los errores. Dominan las lecturas en la caja cerrada de índice $m-1$ por aproximación desde la derecha en ambos tiempos, ajustando las posiciones reales dentro de las mismas filas físicas. En una ventana acotada y para extremos fijos los conos y la finitud local de las marcas justifican esa aproximación con la convención $(s,t]$. Se usa la versión abierta en todo lo que sigue, con cierres en los supremos del límite continuo. Los supremos de premio crudo son finitos en cada muestra también a $T$ fijo por los conos desde o hacia un número finito de sitios, permitiendo esperar al borde temporal de la losa. Para los errores se mantiene el posible valor infinito.

Los supremos en (Z) convergen conjuntamente con el campo a los mismos funcionales de $\mathcal L$. En efecto, al limitar la punta libre a módulo $\le l$ se tiene convergencia conjunta por el resultado en compactos. El coste de retirar el recorte tiende a cero en probabilidad al crecer $l$ uniformemente en límite superior en $T$, por los techos $V_{T,m}-k_m l$ fuera y el piso ajustado en una pareja fija del interior. Para el paisaje el límite del supremo recortado es finito por (DOV) en cajas diádicas y la parábola. En detalle, con probabilidad uno $C_{2^j}\le 2^{j/2}$ eventualmente por suma de colas, y el residuo en duración acotada queda subcuadrático al mover sólo una punta. Se concluye por aproximación en las primeras coordenadas de cualquier lista finita y luego en el producto numerable.

Para tratar también el equilibrio se elige el perfil de entrada independiente del campo entero de relojes, extendiendo los tiempos negativos con relojes privados si hace falta. Sólo se usará el perfil como dato inicial en el tiempo cero. Con $e_T$ la interpolación de $(h_i(0)-h_0(0)+ri)/D_T$ en $i/L_T$, registramos $e_T$ y
$$
             \sup_x |e_T(x)|/(1+|x|)^{3/4}.
$$
Convergen al browniano $\beta$ independiente de $\mathcal L$ y al correspondiente supremo. Por (607) el máximo en radio $2^{j+1}$ tiene norma de orden $p$ a lo sumo $C_p2^{j/2}$, que tras dividir por el peso en la corona deja $C_p2^{-j/4}$. Para la entrada afín basta $e_T=0$. Se puede usar el mismo ambiente para ambas entradas.

### 11.2. Realización simultánea sin sesgar el experimento

Los registros convergen conjuntamente en ley en un producto numerable de espacios separables completos. Incluimos una construcción que recupera los experimentos originales sin condicionar en puntos de masa cero. Fijemos una distancia completa compatible acotada. A cada nivel $j$ hacemos una partición numerable en borelianos de diámetro $\le2^{-j}$ con fronteras nulas para la ley límite. Basta cubrir por bolas en centros densos, eligiendo radios con esferas de masa nula, y restar las bolas precedentes. Se refina con los niveles anteriores para que las particiones sean anidadas.

A cada ley, incluida la límite, le asignamos intervalos dentro de $[0,1]$ de longitudes iguales a las masas de las celdas, subdividiendo cada intervalo según las masas de los hijos en un mismo orden. Para una variable uniforme común fuera de los extremos de los intervalos, en cada nivel fijo la celda elegida para la ley discreta coincide eventualmente con la elegida para la límite. Esto se debe a la convergencia de las masas de las celdas de continuidad y se comprueba inductivamente en el nivel, con sumas finitas de hijos precedentes. Para la ley límite se toma el límite de representantes de las celdas elegidas. Existe por completitud, y tiene la ley pedida por aproximación de pruebas Lipschitz. Para el experimento número $n$ se muestrea **su ley original** restringida a que su registro caiga en la celda seleccionada a nivel $n$, dividiendo por su masa positiva. La mezcla da exactamente la ley original y se pueden usar sorteos privados independientes para estos muestreos. Por los diámetros y la coincidencia eventual en cada nivel fijo todos los registros convergen casi seguramente.

En particular hay acceso y convergencia de los crudos en cada compacto eventualmente en esta realización. Además (Z) proporciona techos lineales en cualquiera de las puntas libres con constantes finitas de la realización para toda la sucesión a partir de cierto índice. Registrar sólo controles ajustados sin identificar su ley conjunta habría dado esta afirmación directamente sólo después de extraer otra subsucesión.

### 11.3. Compactación determinista de rutas, incluso con déficit pequeño

Trabajemos en el evento de probabilidad uno de §11.2 y de (DOV) en todas las cajas enteras. Sean extremos en un compacto de $\mathcal D$ y una ruta con déficit de premio físico $o(D_T)$ respecto del máximo entre sus puntas. En época normalizada $u$ y fila $i_u$ su coordenada es $z=(i_u-cTu)/L_T$. Se usa la posición posterior en un corte, asignando la marca al primer tramo. El centro de (Campo) es aditivo y esa coordenada reproduce la fila exacta. Si se trata de una punta redondeada, el desplazamiento de la posición es a lo sumo $1/L_T$.

La suma de los premios óptimos a través de cualquier corte de la ruta no es menor que $A_T(x,s;y,t)-o(1)$. Para acotar un prefijo de duración posiblemente muy corta se lo prolonga desde $(x,s-1)$ antes de la punta inicial. El premio normalizado del prefijo hasta $(z,u)$ queda acotado por
$$
           A_T(x,s-1;z,u)-A_T(x,s-1;x,s).
$$
La extensión está disponible por el acceso en compactos. El segundo término está acotado en módulo y el primero es $\le C-k|z|$ por (Z), con $k>0$. Para el sufijo se prolonga desde la punta final hasta $(y,t+1)$ y se obtiene el mismo tipo de cota. El piso para la ruta completa es uniforme por convergencia en compactos. Por tanto **todas** sus posiciones están en una caja fija de la realización. La prueba incluye cortes junto a los extremos y ambas caras por límites laterales.

Dados $u<v$ en la ruta con posiciones $z,z'$, su tramo tiene premio normalizado $\ge-C$ al descontar los dos techos anteriores del prefijo y del sufijo. Para $0<\delta<1$ fijo se lo prolonga ahora hacia ambos lados con tramos óptimos de duración $\delta$ a posiciones transversales constantes. Se obtiene el techo
$$
     A_T(z,u-\delta;z',v+\delta)
      -A_T(z,u-\delta;z,u)-A_T(z',v;z',v+\delta).
$$
Es una comparación de premios en el mismo ambiente. Las prolongaciones pueden compartir marcas con el prefijo o el sufijo original, pues éstos no aparecen en la trayectoria prolongada. Si $v-u\le\delta$ y $|z-z'|\ge\epsilon>0$, la convergencia uniforme en compactos separados de la diagonal y (DOV) dan para ese techo
$$
       -\frac{\epsilon^2}{3\delta}
         +C(\omega)\delta^{1/3}\log^{4/3}(C'(\omega)/\delta)
         +o_T(1) .
$$
Se escoge $\delta$ diádico pequeño **antes** de aumentar $T$, en la realización considerada. Esto contradice el piso. Quedan así controladas las oscilaciones a tiempos cortos en la sucesión, aunque las trayectorias crudas sean discontinuas. Interpolar las posiciones en una partición de duraciones físicas entre uno y dos cambia la ruta en $o(1)$ uniforme. Tras reparametrizar afínmente los intervalos de cada ruta a $[0,1]$, hay compacidad subsecuencial en distancia uniforme.

Si los extremos convergen a $(x,s;y,t)\in\mathcal D$ y la ruta converge a $\pi$, entonces para cada partición $s=t_0<\dots<t_p=t$,
$$
        \mathcal L(x,s;y,t)=
          \sum_{j=1}^p\mathcal L(\pi(t_{j-1}),t_{j-1};
                                      \pi(t_j),t_j).
$$
Se usan los cortes correspondientes de la ruta discreta. La suma de los máximos parciales está entre el máximo pleno y éste menos el déficit, por concatenación y optimalidad. Las duraciones de la partición son positivas y se pasa al límite. El argumento es determinista en el evento común, sin necesidad de elegir una partición antes de muestrear. Ésta es una geodésica en la convención de DOV, pues su longitud es el ínfimo de esas sumas.

Así, en **cada** pareja límite donde haya una sola geodésica, todas las rutas discretas de déficit $o(D_T)$ con extremos convergentes a esa pareja convergen a ella en el mismo acoplamiento. Para cada pareja determinista fija la unicidad tiene probabilidad uno por el [teorema 12.1 de DOV](https://arxiv.org/pdf/1812.00309v7#page=64), o por 093 §6. Esto admite una lista numerable determinista. No se afirma unicidad simultánea en todas las parejas. Para expresar la ley de la trayectoria en un intervalo general se usan las simetrías de la definición y del lema 10.2. A $0\le u\le1$ la posición en $s+(t-s)u$ tiene, como proceso, la ley de
$$
       x+(y-x)u+(t-s)^{2/3}\Pi_{0,0;0,1}(u).
$$
El factor transversal y el origen del parámetro siguen de traslación, escala y cizalla. La corrección de la cizalla es aditiva a lo largo de cada partición. No empleamos un teorema de convergencia de geodésicas de la última pasada browniana para las rutas de BD.

**Recíproco con déficit permitido.** Para cualquier geodésica límite dada en el mismo evento, se redondean sus posiciones en los vértices de una partición diádica y se concatenan óptimos discretos en cada trozo. A partición fija hay acceso eventualmente y el déficit normalizado tiende a cero por convergencia de los premios y la identidad de la partición. Se aumenta la partición por etapas suficientemente lentas para que ese déficit siga tendiendo a cero. Toda subsucesión límite de estas rutas coincide con la geodésica en las fechas diádicas y por continuidad en todas las fechas. La compactación anterior garantiza convergencia. En parejas excepcionales esto no prueba que cada geodésica se obtenga mediante **óptimos exactos**.

### 11.4. Orígenes libres

En entrada afín o de equilibrio anclado a tiempo cero, sea $e$ el límite de $e_T$, cero o $\beta$ respectivamente. Por (Z) y el registro del perfil,
$$
   e_T(i/L_T)+A_T(i/L_T,0;y,t)
      \le C(\omega)(1+|i/L_T|)^{3/4}-k|i/L_T|
$$
uniformemente para los destinos en cada compacto de $t>0$, con constantes de ese compacto. El competidor en la fila cero da un piso uniforme eventualmente por acceso y convergencia local. Los orígenes de todas las rutas óptimas, incluso las de déficit $o(D_T)$, permanecen en un compacto de la realización. La lectura con $j=\lfloor cTt+L_T y\rfloor$ satisface, localmente uniforme para $t>0$,
$$
 \frac{h_j(Tt)-h_0(0)+rj-Ttv(r)}{D_T}
        \longrightarrow \max_x\{e(x)+\mathcal L(x,0;y,t)\}.
                                                                  \tag{Perfil}
$$
Se ha usado la malla densa de orígenes y la continuidad, después de quitar la cola. Cada origen límite maximiza la expresión de la derecha. Una ruta casi óptima con origen libre también tiene, entre sus extremos, déficit no mayor que el global. Por §11.3 toda ruta límite es una geodésica desde uno de los orígenes ganadores.

Para cada destino determinista fijo, se puede usar (680) de 093 §6 en los compactos $[-m,m]\times\{y\}$ con el premio $e(x)$ independiente de la losa y luego la unión numerable en $m$. Ese resultado se formuló en unidades de 091. Se traslada multiplicando las posiciones por $b$ y los premios por $a$, ya que el límite sin esos factores tiene ley $a\mathcal L(x/b,s;y/b,t)$. Se obtiene una sola pareja maximizante y una sola geodésica, por tanto convergencia de todas las rutas, también para listas numerables de destinos prefijados. En el caso de coeficientes móviles se aplica esta justificación de la propiedad de la ley del paisaje en una subsucesión de factores convergentes. La unicidad entre extremos deterministas de DOV por sí sola no permitiría sustituir el origen por el ganador aleatorio dependiente de la losa.

### 11.5. Momentos en el acoplamiento

En cada compacto de $\mathcal D$ el supremo del módulo de la versión de (Campo) con piso tiene todas las normas de orden fijo uniformemente acotadas. Para comprobarlo, (657) controla la cola a nivel $C\delta^{-\theta/8}$ con coste $C_j\delta^j$ hasta $\delta=1/T$. Integrando con $j$ grande se obtiene la cota en todo el rango hasta $CT^{\theta/8}$. En el extremo restante se usa Cauchy–Schwarz con el fallo de coste $C_jT^{-j}$ y el techo crudo polinómico en $T$ de 001 §1. Para este último basta esperar hasta el borde derecho del intervalo de tiempo ampliado y sumar la cota de listas sobre $O_m(T+1)$ sitios posibles de llegada, añadiendo el centro determinista de tamaño $O_m(T+1)$. El acceso simultáneo falla con probabilidad exponencial por 091 §4. Por integrabilidad uniforme de órdenes mayores, el error uniforme del campo con piso en el acoplamiento converge a cero también en $L^p$ para cada $p<\infty$. No se toman momentos de $-\infty$.

Para los óptimos entre extremos fijos, en cualquier corte las prolongaciones de §11.3 dan techos con descuento lineal a partir de (655) y los pisos diagonales en la caja ampliada. El piso pleno está controlado por el supremo anterior. En el buen suceso de acceso simultáneo se obtiene por tanto una cota de todo orden de la posición transversal suprema de todos los óptimos. En el fallo, las listas de 001 §1 pagan cualquier orden fijo por el coste exponencial, asignando una trayectoria acotada auxiliar si el par no es accesible. En el caso de origen libre hacia un destino fijo basta directamente (609) con su control de los desvíos de todos los óptimos. En los casos de unicidad anteriores la convergencia de las trayectorias normalizadas vale así también en cada $L^p$ de la distancia uniforme.

## 12. Leyes límite de altura y constantes

Para $j=\lfloor cT\rfloor$, escribamos $W_T(r;j)$ para la altura desde $-ri$ más $rj$, y en la tercera línea tomemos el equilibrio de precio $r$. Por (Campo), (Perfil) y (622) se tiene, conjuntamente en el acoplamiento anterior y con convergencia de todos los momentos de orden finito,
$$
 \begin{aligned}
   \frac{H^+_{0,T}(0,j)+rj-Tv(r)}{D_T}
        &\Longrightarrow \mathcal L(0,0;0,1),\\
   \frac{W_T(r;j)-Tv(r)}{D_T}
        &\Longrightarrow \sup_x\mathcal L(x,0;0,1),\\
   \frac{h_j(T)-h_0(0)+rj-Tv(r)}{D_T}
        &\Longrightarrow \sup_x\{\beta(x)+\mathcal L(x,0;0,1)\}.
 \end{aligned}                                                      \tag{Alturas}
$$
El precio en el centro físico de la primera lectura es $-rj$ al despejar $H^+$. Si $j/T=c$ se usa exactamente $Tg(c)=Tv(r)-rj$ por dualidad. El piso en la semilla no afecta a la ley límite. Las tres variables límite están construidas con el mismo paisaje y $\beta$ independiente.

Las identificaciones adicionales se comprueban en las fuentes siguientes.

* La primera ley es Tracy–Widom GUE por [DOV, definiciones 10.1 y 8.1 y teorema 2.3](https://arxiv.org/pdf/1812.00309v7#page=15). Por inversión espacio-temporal del paisaje y estacionariedad, la columna $x\mapsto\mathcal L(x,0;0,1)$ tiene la ley de la fila $x\mapsto\mathcal L(0,0;-x,1)$. Por la fórmula (6) de Dauvergne y Zhang y [Matetski, Quastel y Remenik, *The KPZ fixed point*, v3, (4.14)](https://arxiv.org/pdf/1701.00018v3#page=26), ésta se escribe $\mathcal A_2(-x)-x^2$. El cambio de signo de $x$ se absorbe en el supremo y en la reflexión de $\beta$.
* Para la segunda, el [teorema 1 de Corwin, Quastel y Remenik, *Continuum statistics of the Airy2 process*, v4](https://arxiv.org/pdf/1106.2717v4#page=1) da función de distribución $F_{\rm GOE}(4^{1/3}s)$. La variable es $2^{-2/3}{\rm TW}_{\rm GOE}$. Para la ley espacial desde el plano, (4.15) de Matetski, Quastel y Remenik da la convención $2^{1/3}\mathcal A_1(2^{-2/3}y)$ en duración uno.
* La tercera ley es Baik–Rains por [Chhita, Ferrari y Spohn, *Limit distributions for KPZ growth models with spatially homogeneous random initial conditions*, v3, corolario 2.3, (2.9)](https://arxiv.org/pdf/1611.06690v3#page=6). En esa fuente el proceso que se suma a $\mathcal A_2(x)-x^2$ es $\sqrt2$ veces un browniano bilateral estándar independiente, como en (Alturas). Sólo se usa esta identidad variacional.

En la vertical $r=0,c=0$ por simetría y diferenciabilidad de $v$ en el interior. El segundo numerador es entonces $B_T^{\rm plano}-Tv(0)$, donde $B_T^{\rm plano}$ es la lectura plana original en cero. En las unidades clásicas de §10 se concluye
$$
       T^{-2/3}\operatorname{Var}(B_T^{\rm plano})
             \longrightarrow
       \sigma(0)^2\,2^{-4/3}\operatorname{Var}({\rm TW}_{\rm GOE}).
$$
Con (BD) en unidades propias se divide la varianza por $D_T^2$ y queda el factor $2^{-4/3}\operatorname{Var}({\rm TW}_{\rm GOE})$. Esta versión no asegura por sí sola que $D_T/T^{1/3}$ converja.

## 13. Procedencia, comprobaciones y límites del dictamen

Los capítulos 70–72 de la auditoría de densidad fija son la fuente interna de la comparación. La demostración anterior vuelve a establecerla en el lenguaje de núcleos y conserva el control de tests borelianos y del nivel vertical. Leí los originales en el corte indicado por las primeras doce cifras SHA-256 siguientes.

| Fuente | Huella | Parte contrastada |
|---|---|---|
| [70, interfaces](../../avances/auditoria_kpz/prueba/70_interfaces.md) | 8ad3c73df092 | Recortes, factor al cambiar pendiente, dos huecos y variación total |
| [71, barreras](../../avances/auditoria_kpz/prueba/71_barreras.md) | 4d98ca8502d9 | Orientaciones, contactos opuestos, visita y coste final |
| [72, transición](../../avances/auditoria_kpz/prueba/72_transicion.md) | d8bd38640c61 | Sustitución, pares, soporte e identificación |
| [73, referencia](../../avances/auditoria_kpz/prueba/73_referencia.md) | 7310862c0d6d | Geometría e invariancia |
| [74, aplicación unilateral](../../avances/auditoria_kpz/prueba/74_osbd.md) | a6be33d5442d | Unidades y orden de límites |
| [75, tubos](../../avances/auditoria_kpz/prueba/75_tubos.md) | b8f4c029dc71 | Prolongación con cinco premios y acoplamiento de fuentes |
| [001, inserción](../avances/001_insercion.md) | v2, 94519088611d | §1, caminos y conos |
| [007, equilibrio](../avances/007_equilibrio.md) | v2, 43e15dbe86d2 | §§1–2, incrementos estacionarios |
| [088, duplicación](../avances/088_duplicacion.md) | v1, a4dd657f7914 | §§1 y 6, (607),(609),(620) |
| [089, fijación](../avances/089_fijacion.md) | v1, 0f961d245fb1 | §§1–2, (622),(625) |
| [091, tramos](../avances/091_tramos.md) | v1, b8016e728371 | §§1–6, (654)–(660) |
| [093, franja](../avances/093_franja.md) | v1, e39aa79cbc7d | §6, (680), sólo para la unicidad con datos exteriores y como alternativa de puntas fijas |
| [Ruta al paisaje](ruta_paisaje.md) | v1, 35ed6499d8a1 | §§1–4 y 7, contraste de normalización y alternativa de tangente |

Para el contraste complementario consulté las [lecturas de cierre](../../avances/auditoria_kpz/lecturas/cierre_paisaje.md), huella 3fe46e6572f2, y las observaciones sobre [comparación](../../avances/auditoria_kpz/lecturas/integral_comparacion.md), b616b580261a, [barreras](../../avances/auditoria_kpz/lecturas/integral_barreras.md), 2e207c550498, y [referencia](../../avances/auditoria_kpz/lecturas/integral_referencia.md), 5810898aa59e. Las fuentes externas se indican al aplicar cada teorema, con la versión que fija sus convenciones y numeración.

**Insumos para la normalización clásica.** En el corte de las 03:26 de Santiago, las notas [106](../avances/106_compresibilidad.md) v1 §3, 1b9882d25f21, [107](../avances/107_browniano.md) v1 §§1 y 4, b2808a4717a6, y [108](../avances/108_curvatura.md) v1 §§1 y 5, fea7e2e40c49, proporcionan respectivamente (775)–(776), (779) y (782) bajo sus dependencias. Esos tres resultados implican (BD) en todo compacto interior. Para el perfil se toma $n=\lfloor B_T^2\rfloor$ con interpolación y razón $n/B_T^2\to1$, usando (779) en cada intervalo fijo y la continuidad de $\chi$. Para la primera línea basta la expansión uniforme de $v'$ por (782), la integración y la ecuación de la escala. Ninguna de las pruebas de §§1–9 necesita estas notas. En mi [dictamen de 108](108.md) tomo (778) como insumo revisado aparte.

**Separación de dependencias.** La comparación de pares de §§1–7 se prueba sin resultados de modelos integrables. Para obtener la ley del campo se usan la construcción y aproximación de DOV, la invariancia de la componente cero del horizonte y el teorema de caracterización en tiempos racionales. La inversión de un proceso estacionario de TASEP no interviene. La identificación nominal de las tres leyes de §12 es posterior. El argumento de caminos de §11 necesita convergencia del campo completo, control de colas de las puntas y la cota (DOV). La unicidad en puntas prefijadas basta para trayectorias entre ellas. Para un origen seleccionado por el mismo paisaje se emplea la unicidad con premios de 093. La comprobación de los resultados citados de BD y, en particular, la obtención de (BD) desde los relojes son tareas distintas de esta comparación.

[001]: ../avances/001_insercion.md
[007]: ../avances/007_equilibrio.md
[088]: ../avances/088_duplicacion.md
[089]: ../avances/089_fijacion.md
[091]: ../avances/091_tramos.md

