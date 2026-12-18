# Orden cúbico en la pendiente central sin suponer (IB)

**Teorema bajo (CU).** Para cada compacto interior $K$, con constantes positivas locales, se tiene
$$
 \boxed{\displaystyle
 d_K b^3\ \le\ L_c(b)-bg(c)\ \le\ \Delta_b(\rho)\ \le\ C_K b^3,\qquad
 \rho\in K,\quad c=v'(\rho),\quad 0<b<b_K .}
 \tag{Centro}
$$
El orden inferior se obtiene sin saber si hay límite de las razones. Los insumos son [varianza](varianza.md), [consecuencias](consecuencias.md) §2, [contactos](contactos.md) y [máximos](maximos.md). La ley de equilibrio es la ordinaria a tiempo estacionario.

## 1. La losa límite

En una sucesión de pendientes de $K$, extraídas convergentes, y escalas $B\to\infty$, usamos $T=B^3$, $R=B^2$ y la dirección $c$ de cada pendiente. Consideramos el perfil inicial centrado anclado, dividido por $B$, en escala espacial $R$, y los premios del futuro de duración $T$ en coordenadas $(x,0;y,1)$ de [consecuencias](consecuencias.md) §2. Tras extraer conjuntamente escribimos $X(x)$ y $L(x,y)$ para un límite. Son independientes. Se puede tomar $n=\lfloor R\rfloor$ en las notas espaciales, por ajuste, continuidad límite y cambio de escala por un factor tendiendo a uno.

Precisamos las propiedades utilizadas.

* $X$ tiene incrementos estacionarios centrados, $X(0)=0$ y las estimaciones de [contactos](contactos.md) y [máximos](maximos.md). Sus incrementos sobre todo intervalo de longitud positiva tienen soporte no acotado en ambas direcciones por (OrdenConvexo). Se tiene $\mathbb E\sup_{|s|\le D}|X(s)|^q\le C_{q}D^{q/2}$ para $D>0$, $q>2$, por (EspP) y encadenamiento.
* El campo $L$ es continuo, estacionario bajo traslación simultánea de los dos argumentos y asociado. Para funciones continuas acotadas crecientes de un número finito de entradas la asociación pasa al límite desde los relojes de Poisson. En efecto, añadir marcas sólo aumenta los premios $H^+$ y la interpolación puede tomarse por combinaciones convexas. Por aproximación monótona y continuidad se aplica también a intersecciones finitas de condiciones decrecientes $L\le u$ en conjuntos cerrados, usando listas densas y pasando por límites numerables.
* Hay $a>0$ tal que, en dos celdas unitarias de índices enteros $i,j$,
$$
 \mathbb P\{\sup_{[i,i+1]\times[j,j+1]}L>-a|j-i|^2\}
                 \le C_q(1+|j-i|)^{-q}\qquad(q<\infty).
 \tag{Celda}
$$
También el máximo positivo de $L$ en esas celdas tiene momentos de cada orden acotados uniformemente. Es el cambio de pendiente de [G] §14.3 (ColL). A diferencia $m=j-i$ fija, se centra en la dirección $c+mR/T$ al pasar al límite. Las posiciones relativas en las dos celdas quedan en un compacto fijo de las nuevas coordenadas, los momentos de los supremos centrados son uniformes por [G] §§14.1–14.3, y el cambio de tangente resta al menos $a_1m^2-C(1+|m|)$ por (CU). El margen se comprueba a $m$ fijo antes de sacar el límite superior, con constantes independientes de $m$. Se aplica Markov a orden arbitrario y se disminuye $a$. En particular los supremos sobre un argumento libre se alcanzan y son localmente continuos en el otro.
* Para la evolución
$$
                 Y(y)=\max_{x\in\mathbb R}\{X(x)+L(x,y)\}
 \tag{Evol}
$$
se tiene $\mathbb E Y(0)=0$ y $Y-Y(0)\overset{\rm ley}=X$. En efecto en una lista fija de destinos se restringen los orígenes a una ventana de radio $D R$ por (OriM) de [G] y [Objetivo 1] §84, con costo de probabilidad que se anula al crecer $D$. En cada ventana fija el fallo de acceso tiene probabilidad tendiente a cero incluso uniendo toda la malla, y las correcciones afines se suman exactamente. En el límite, (Celda) y la cota maximal de $X$ dan la localización simultánea en compactos y la continuidad de $Y$. En la aproximación microscópica la ley de los incrementos finales es estacionaria y la media en la característica es cero. Los momentos de (Transporte) dan integrabilidad uniforme para pasar la media. Esto prueba las afirmaciones, incluidas las leyes de procesos por continuidad.

Una propiedad útil de la losa es
$$
                \big(L(x,y)\big)_{x,y}\ \overset{\rm ley}=
                \big(L(-y,-x)\big)_{x,y}.
 \tag{Reflejar}
$$
La comprobamos para el convenio de OSBD. Para $j>i+1$, $\max\{H(i,j),H(i,j-1)\}$ es el largo máximo de una palabra de marcas ordenadas en tiempo, con primer índice en $\{i,i+1\}$, último en $\{j-1,j\}$ y pasos de tamaño cero o uno. Se permiten cobros verticales adicionales y la ausencia de palabra da $-\infty$. Invirtiendo tiempo y negando los índices se obtiene exactamente la clase de palabras para $\max\{H'(-j,-i),H'(-j,-i-1)\}$ en los relojes transformados. Se pueden usar los mismos relojes transformados para todas las parejas y trasladar todas las filas por $\lfloor cT\rfloor$. En coordenadas centradas las parejas transformadas son $(-y,-x)$ salvo redondeos. La diferencia de una fila en cada máximo cuesta $o_{\mathbb P}(1)$ tras escalar por el ajuste local en compactos, y el cambio de centrado cuesta $O_K(B^{-1})$. Se usa $j-i\sim cT$ y el acceso con probabilidad tendiendo a uno. Así se prueba (Reflejar) sin postular simetría para el premio discreto de una única pareja.


## 2. Pérdida estricta si todos los premios son no positivos

Vamos a excluir
$$
          \mathbb P\{ L(x,y)\le0\text{ para todos }x,y\}=1 .
 \tag{Techo}
$$
Supongámoslo. Primero probamos que con probabilidad positiva $\sup_y L(0,y)<0$. Si el supremo fuese cero casi seguramente, por (Reflejar) también $\max_x L(x,0)=0$ casi seguramente. Se toma el primer punto $x_*$ de máximo, medible por continuidad y (Celda). Su módulo tiene momentos de todo orden pues si está lejos alguna celda lejana alcanza cero. Por independencia,
$$
             Y(0)\ge X(x_*),\qquad \mathbb E X(x_*)=\mathbb E Y(0)=0 .
$$
Por tanto hay igualdad casi segura. El competidor $x_*+1$ implica
$$
             X(x_*+1)-X(x_*)\le -L(x_*+1,0)
$$
casi seguramente. Condicionando en $L$, el miembro izquierdo tiene la ley de $X(1)$ y el derecho es finito. Esto contradice (OrdenConvexo).

Por continuidad local del supremo y traslación se obtienen $h>0$, $r>0$ tales que con probabilidad positiva $L(x,y)\le-h$ para $|x|\le r$ y todo $y$. Cubriendo una celda por una cantidad finita de tales intervalos y usando asociación de sucesos decrecientes resulta para algún $\epsilon>0$
$$
       \mathbb P\{\sup_{x\in[i,i+1],\,y\in\mathbb R} L(x,y)\le-h\}
                     \ge\epsilon\quad(i\in\mathbb Z).
 \tag{Perder}
$$
Las constantes en este paso pueden depender de la ley límite.

Para un entero $D\ge2$ sea $M_D=\max_{[0,D]}X$. En el suceso (Pocos) para $N=D-1$, de probabilidad al menos $\pi$, los puntos con $X\ge M_D-h$ están cubiertos por $\le k_h$ celdas unitarias con $k_h$ fijo. Fijamos esas celdas por el perfil. Por independencia de $L$ y asociación, con probabilidad condicional al menos $\epsilon^{k_h}$ todas cumplen (Perder). En los demás puntos basta (Techo). Por tanto
$$
 \mathbb P\left\{\sup_{x,y\in[0,D]}(X(x)+L(x,y))\le M_D-h\right\}
                        \ge\pi\epsilon^{k_h}.
 \tag{Bajar}
$$
Fuera del evento siempre hay la cota superior $M_D$ con los dos argumentos restringidos.

## 3. El aporte exterior se anula

Los incrementos de $X$ son ergódicos para la traslación entera y reanclaje. En efecto para dos funciones cilíndricas Lipschitz acotadas de incrementos en compactos separados por $m$ grande, se aplica [G] (Mix) en la malla como en [G] §12.3. La constante de Lipschitz de la primera en gradientes es $O(n^{-1/2})$, la longitud de su soporte $O(n)$ y el radio de exclusión proporcional a $mn$. Se obtiene $O(m^{-1/2})$ después de pasar al límite. Estas funciones generan la sigma álgebra del perfil anclado y son densas en segunda norma, por lo que hay mezcla para la acción.

En particular $\sup_{x\ge0}X(x)=+\infty$ casi seguramente. La finitud es un suceso invariante, y si tuviera probabilidad uno los $X(D)^+$ estarían acotados en probabilidad, incompatible con (OrdenConvexo) y los momentos de (EspP). En detalle $\mathbb E X(D)^+\ge k\sqrt D$ y $\mathbb E X(D)^2\le CD$ implican una probabilidad positiva uniforme de superar $k\sqrt D/2$. Lo mismo vale hacia la izquierda. Por tanto
$$
                M_D-X(0)\to+\infty,\qquad M_D-X(D)\to+\infty
                         \quad\text{en probabilidad}.
$$

Consideremos
$$
 U_-=\sup_{x\le0,\ y\ge0}\{X(x)-X(0)+L(x,y)\},
 \qquad
 U_{+,D}=\sup_{x\ge D,\ y\le D}\{X(x)-X(D)+L(x,y)\}.
$$
El segundo tiene ley independiente de $D$ y ambos tienen partes positivas integrables. Para verificarlo, en los pares opuestos de celdas a distancia de índices $j$ hay $O(1+j)$ términos, con norma $q$ de la oscilación desde la frontera $O_q(\sqrt{1+j})$. En el éxito de (Celda) se resta $a j^2$, por lo que el exceso positivo tiene esperanza sumable a orden $q$ grande. En el fallo se usa Cauchy–Schwarz, los momentos del máximo positivo de $L$ y la probabilidad de (Celda) a orden grande. Los pares próximos no requieren sustracción. Por lo tanto
$$
 \mathbb E\left(\sup_{x\notin[0,D],\,y\in[0,D]}(X(x)+L(x,y))-M_D+h\right)^+
                      \longrightarrow0 .
$$
En efecto sean $G_-=M_D-X(0)$ y $G_+=M_D-X(D)$. Los dos excesos $(U_-+h-G_-)^+$ y $(U_{+,D}+h-G_+)^+$ se anulan en probabilidad por ajuste de $U_-,U_{+,D}$ y divergencia de $G_-,G_+$. Son uniformemente integrables por dominación por $(U_-+h)^+$ y $(U_{+,D}+h)^+$ de leyes fijas, sin ninguna independencia.

Al combinar con (Bajar) resulta $\mathbb E\max_{[0,D]} Y\le\mathbb E M_D-h\pi\epsilon^{k_h}+o(1)$. Pero (Evol) da igualdad de ambas esperanzas de máximos para todo $D$. Esto excluye (Techo).

## 4. Paso a las presiones

Si fallara el minorante para $\Delta_b(\rho)$ habría $\rho\in K$ móviles, $b\downarrow0$, con $\Delta_b(\rho)\le\epsilon_b b^3$ y $\epsilon_b\to0$. Elegimos $l_b\to\infty$ con $\epsilon_b l_b^2\to0$ y usamos $B=l_b/b$. A todo $\theta>0$ fijo la convexidad de la presión centrada en el parámetro y su valor cero en el origen dan
$$
 T\Delta_{\theta/B}(\rho)\le \theta\epsilon_b l_b^2\longrightarrow0 .
$$
Cada premio centrado a extremos fijos en acceso se mayoriza por el premio de entrada lineal de pendiente $\rho$ centrado. Por supermultiplicatividad su cola positiva a altura $uB$ se acota por $\exp(-\theta u+T\Delta_{\theta/B}(\rho))$. El fallo de acceso cuesta $o(1)$. Pasando al límite y luego a $\theta\to\infty$ se obtiene (Techo) por densidad y continuidad, contradicción. Por consiguiente $\Delta_b(\rho)\ge d_K b^3$ para $b$ pequeño en todo compacto interior.

Por dualidad de [A] §§2 y 11.3, $g(c)=v(\rho)-c\rho$ y
$$
 L_c(b)-bg(c)=\min_r\left(\Delta_b(r)+
                    b[v(r)-v(\rho)-c(r-\rho)]\right).
$$
La evaluación en $\rho$ y (PresionFinal) dan las dos cotas superiores de (Centro). En una ampliación compacta con margen se aplica el minorante recién probado a $\Delta_b(r)$. Fuera de la ampliación la pérdida respecto de la tangente es uniformemente positiva por (CU) hasta el margen y convexidad global más allá. Como $\Delta_b(r)\ge0$, esto concluye (Centro). De hecho cada minimizador cumple $|r-\rho|\le C_K b$.

La prueba no identifica el coeficiente de $b^3$. Sí excluye una pérdida de orden en la pendiente prescrita, aun al tomar pendientes móviles. En particular el supuesto de segundo orden de [E] §10 sigue siendo necesario en esa ruta para la fórmula puntual (CLP), no para (Centro).


## 5. Puentes positivos y cola de la semilla

La exclusión de (Techo) da información a tiempo finito. Para todo compacto interior $K$ hay $a,d,C>0$ tales que, uniformemente en $\rho\in K$, $c=v'(\rho)$, $|n-cT|\le1$, $T$ grande y $1\le u\le aT^{2/3}$,
$$
 \boxed{\quad
 e^{-C u^{3/2}}\le
 \mathbb P\{H(T,n)+\rho n-Tv(\rho)\ge u T^{1/3}\}
       \le e^{-d u^{3/2}} .
 \quad}
 \tag{Derecha}
$$
El evento exige acceso. Además
$$
                  \operatorname{Var}H^+(T,n)\asymp_K T^{2/3}.
 \tag{VarSemilla}
$$

**Prueba.** Para $t$ suficientemente grande existen $A,\delta,p>0$ uniformes y un desplazamiento determinista $m=m(\rho,t)$ tales que
$$
 |m-ct|\le A t^{2/3},\qquad
 \mathbb P\{H(t,m)+\rho m-tv(\rho)\ge\delta t^{1/3}\}\ge p.
 \tag{Subir}
$$
De lo contrario se pueden tomar $A=j,\ \delta=p=1/j$ y una sucesión de fallos a tiempos tendiendo a infinito. A extremos reescalados fijos se aplica el fallo con $m$ igual al desplazamiento exacto, por traslación. El acceso falla con probabilidad que se anula. Extrayendo un límite como en §1, pasando primero en cada pareja racional y luego por continuidad se obtiene (Techo). Este argumento usa que los §§1–3 excluyen (Techo) en **todo** límite, independientemente del §4.

Fijamos un factor $L$ grande, un entero $q\ge q_0$ y $t=T/(q(1+L))$. Aprovechamos $q$ éxitos independientes de (Subir) en losas consecutivas y una última losa de duración $s=Lqt$ y desplazamiento $k=n-qm$. Si $t$ es suficientemente grande, $k/s$ pertenece al interior de la imagen por $v'$ de una ampliación del compacto con margen fijo. Allí (ParPu) de [F] da
$$
 0\le sv(\rho)-\rho k-sg(k/s)
 \le C(k-cs)^2/s \le 2CA^2 q t^{1/3}/L+2C/(Lqt).
$$
Elegimos $L$ para que esto cueste a lo sumo $\delta q t^{1/3}/4$ para $t$ grande. Por [F] (Pu) con (PresionFinal), el déficit respecto de $s g(k/s)$ de $H^+(s,k)$ tiene primera media positiva a lo sumo $C(Lq)^{1/3}t^{1/3}$. En (SupPu) se toma $M$ constante uniforme y corte inferior $(Ms)^{-1/3}$, con margen fijo de dirección. Para $q_0$ suficientemente grande, por Markov y descontando el fallo exponencial de acceso, la conexión tiene premio respecto de la tangente al menos $-\delta q t^{1/3}/2$ con probabilidad al menos $1/2$. La concatenación tiene ganancia
$$
       \ge \frac{\delta q^{2/3}}{2(1+L)^{1/3}}T^{1/3}
$$
con probabilidad al menos $p^q/2$. Tomando $q=\lceil C_* u^{3/2}\rceil$ con $C_*$ suficientemente grande y después $a$ pequeño para mantener $t$ grande, se obtiene el minorante. El mayorante es Chernoff con el premio de entrada lineal, (Sand) de [A] y (PresionFinal) a parámetro $\lambda\sqrt u/T^{1/3}$ con $\lambda$ pequeño.

La media de $H^+(T,n)+\rho n-Tv(\rho)$ es a lo sumo $O_K(T e^{-d'T})$. En efecto con acceso se compara con $W_T^n(\rho)-Tv(\rho)$ y en el fallo la corrección en el premio es a lo sumo $(\rho n)^+$ porque $W_T^n\ge0$. Jensen y (Sand) dan $\mathbb E W_T^n\le Tv(\rho)$ dejando tender el parámetro a cero. Por lo tanto (Derecha) con $u=1$ da el minorante de (VarSemilla). Para el mayorante se usa (Pu) con (ParPu) para la parte negativa y (Sand) a parámetro $T^{-1/3}$ para la positiva. El fallo de acceso cuesta un error exponencial multiplicado por una potencia de $T$.

Esto también da un segundo camino al minorante de (Centro). Para $M$ grande fijo se toma $n=\lceil c(M/b)^3\rceil$, $T=n/c$. El éxito a $u=1$ y [A] (LPt) dan $L_c(b)-b g(c)\ge (b T^{1/3}-C)/T$. Vale uniformemente en el compacto. En la escala de desviaciones moderadas el exponente de $u$ de (Derecha) está identificado, sin la constante exacta de la tasa.

**Direcciones próximas.** Para $A_0$ fijo, $|n-cT|\le A_0T^{2/3}$, el mismo minorante de (Derecha) vale con constantes que pueden depender de $A_0$. Basta trabajar en la dirección $n/T$ dentro de la ampliación y gastar $C A_0^2 T^{1/3}$ por (ParPu), reduciendo $a$ si hace falta. En particular cada variable $L(x,y)$ de §1 tiene soporte superior no acotado en cualquier límite, por la versión de Portmanteau para intervalos cerrados.

