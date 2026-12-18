# El horizonte de pendientes finitas por colas brownianas

## 1. Afirmación y fuentes

Sea $\mathcal L$ el paisaje de [Dauvergne, Ortmann y Virág v7](https://arxiv.org/pdf/1812.00309v7), abreviado DOV. Usaremos la convergencia de la hoja browniana con sus constantes del teorema 1.3 y las propiedades de referencia de [73, geometría](../prueba/73_referencia.md). Para $s>0$ escribimos
$$
       \mathcal L_s h(y)=\sup_x\big\{h(x)+\mathcal L(x,0;y,s)\big\},
            \qquad [h](x)=h(x)-h(0).
$$
Si $f,g$ son continuas en la recta y $g-f\to-\infty$ en $-\infty$, ponemos
$$
   L_f g(t)=f(t)+\max_{z\le t}\{g(z)-f(z)\},\qquad
   U_i(b)=[L_{b_1}\cdots L_{b_{i-1}}b_i].
$$
Así $U_1(b)=[b_1]$. Componemos de derecha a izquierda. La fila de $k$ funciones ancladas se escribe $U(b)$. Para las funciones que usamos hay pendientes estrictamente crecientes en el infinito izquierdo, de modo que las operaciones están definidas. Si $(g-f)(z)/z\to\lambda>0$ allí, su máximo corrido dividido por $t$ tiende a $\lambda$ cuando $t\to-\infty$, encajando con las dos pendientes $\lambda\pm\epsilon$. Esto verifica el dominio al componer. La continuidad y la medibilidad se obtienen por maximización en compactos que agotan el semieje.


**Teorema.** Sean $a_1<\cdots<a_k$ reales y $b_i$ movimientos brownianos bilaterales anclados independientes, de varianza dos y derivas $a_i$. La familia $U(b)$ se proyecta en cualquier sublista según la misma construcción para esa sublista de derivas. Si $b$ es independiente de $\mathcal L$ entonces, para todo $s>0$,
$$
              \big([\mathcal L_s U_i(b)]\big)_{i=1}^k
                              \ \stackrel{\rm ley}= U(b).
                      \tag{Invariancia conjunta}
$$
En particular cada marginal es browniana con la deriva correspondiente. En cada pareja basta una sola aplicación de $L$ y dos movimientos independientes.

Se trata de la parte de la invariancia conocida del horizonte estacionario que se emplea en [72](../prueba/72_unicidad.md) y [73](../prueba/73_referencia.md), véase [Busani, Seppäläinen y Sorensen v8, teorema 2.1 y definición D.1](https://arxiv.org/pdf/2203.13242v8#page=7). Damos una deducción que no usa ese teorema, la unicidad del horizonte ni las geodésicas semiinfinitas. Las identidades de intercambio y conservación para última pasada browniana se corresponden con [Seppäläinen y Sorensen, lema 7.6 y teoremas 7.9 y 7.11](https://arxiv.org/pdf/2112.10729#page=35). Escribimos las pruebas para fijar signos, varianzas y anclajes. La inversión de una cola y el recorte con dos inclinaciones provienen del argumento para una marginal en [N385 §7](../lecturas/revisar_huecos_inversos.md).


## 2. Una pareja

Dados $f,g$ de pendientes crecientes como antes, escribimos
$$
       d=g-f,\quad M(t)=\max_{z\le t}d(z),\quad
                 D=f+M,\qquad C=g-M.
$$
Las pendientes de $D,C$ son las de $g,f$ respectivamente. Para toda entrada $h$ de pendiente mayor que ambas,
$$
                         L_f L_g h=L_D L_C h.
                         \tag{Intercambio}
$$
En efecto, en el primer miembro la contribución con origen en $u\le t$ vale
$$
             f(t)+h(u)-g(u)+\max_{[u,t]}d .
$$
En el segundo miembro cambia sólo el último término, por
$$
                M(t)+M(u)+\max_{[u,t]}(d-2M).
$$
Si $M(t)=M(u)$ la igualdad es inmediata. En el otro caso $\max_{[u,t]}d=M(t)$. El máximo de $d-2M$ es $-M(u)$, ya que $d\le M$ y por continuidad se llega a $d=M(u)$ por primera vez en el intervalo antes de superar ese nivel. Esto prueba la identidad incluso antes de tomar el supremo sobre $u$.

**Propiedad de Burke.** Para $f,g$ brownianos anclados independientes de varianza uno y derivas $\rho<\lambda$, $[D],[C]$ son brownianos independientes con derivas $\lambda,\rho$, en ese orden. Además
$$
                         \mathbb E (D(t)-g(t))=\frac1{\lambda-\rho}.
                      \tag{Media de cola}
$$


En efecto, $U=(g+f)/\sqrt2$ y $V=(g-f)/\sqrt2$ son movimientos independientes de varianza uno con derivas $(\lambda+\rho)/\sqrt2$ y $\mu=(\lambda-\rho)/\sqrt2$. Sean
$$
               m=M/\sqrt2,\quad Z=m-V,\quad W=m+Z .
$$
Así $D=(U+W)/\sqrt2$ y $C=(U-W)/\sqrt2$. Por los incrementos sobre el pasado invertido, $Z(t)$ es independiente de los incrementos futuros de $V$ y tiene la ley del máximo de un browniano de deriva $-\mu$ a partir de cero. Esta ley tiene densidad $2\mu e^{-2\mu x}$ para $x>0$. La probabilidad de alcanzar $x$ es $e^{-2\mu x}$ deteniendo la exponencial de parámetro $2\mu$ entre $x$ y $-A$ y enviando $A$ a infinito. Como $D-g=\sqrt2 Z$ obtenemos (Media de cola).

Desde $Z(t)=x$ se refleja en cero un browniano de deriva $-\mu$ iniciado en $x$, con regulador acumulado $l=m(t+h)-m(t)$ en el paso de longitud $h$. Para el punto final $y=Z(t+h)$ y la marca $l$, el núcleo sin deriva tiene una parte en $l=0$ y otra en $l>0$,
$$
 \begin{aligned}
   &(\phi_h(y-x)-\phi_h(y+x))\,dy\,\delta_0(dl),\\
   &2(x+y+l)\phi_h(x+y+l)\,dy\,dl/h ,
 \end{aligned}
$$
donde $\phi_h$ es la densidad normal centrada de varianza $h$.


La primera parte es reflexión en cero. Para la segunda, si el incremento libre termina en $v>-x-l$ y su mínimo es menor que $-x-l$, la densidad en $v$ es $\phi_h(v+2x+2l)$ por reflexión. Se deriva con signo negativo en $l$ a $v$ fijo y se sustituye $v=y-x-l$. No hay masa en $y=0$, pues el mínimo del movimiento libre no está en el extremo final casi seguramente.

Para la deriva $-\mu$ se multiplica en ambos casos por
$\exp\{-\mu(y-x-l)-\mu^2 h/2\}$, por cociente de densidades de los incrementos libres finales y conservación de los puentes a extremo fijo. Al multiplicar por $2\mu e^{-2\mu x}dx$ se obtiene una medida simétrica en $x,y$ para cada marca. Dada una partición finita de cualquier intervalo, los núcleos con marcas se componen por independencia de los incrementos de $V$. La simetría permite invertir la cadena con sus marcas, invirtiendo el orden de las duraciones. El incremento de $W$ es $l+y-x$. En el paso invertido corresponde al incremento de $V$, pues $V=m-Z$. Se sigue que los incrementos de $W$ en la partición son independientes con las mismas leyes que los de $V$. Como $W$ depende sólo de $V$, es independiente de $U$. La transformación ortogonal de $U,[W]$ da ahora la afirmación. Por multiplicación común, la afirmación de independencia y conservación de las derivas vale también para cualquier varianza común positiva.

## 3. Una lista y una fila adicional

En esta sección suponemos que $b_1,\ldots,b_k$ son movimientos brownianos independientes con igual varianza positiva, anclados y de derivas estrictamente crecientes. Sea $f$ un movimiento independiente con esa varianza y deriva estrictamente menor que todas ellas. Ponemos $C_0=f$ y sucesivamente


$$
              D_i=L_{C_{i-1}}b_i,\qquad
              C_i=C_{i-1}+b_i-D_i .
$$
Por inducción, $[D_1],\ldots,[D_i],[C_i]$ son independientes con las leyes de $b_1,\ldots,b_i,f$. En cada paso anterior las constantes se pueden ignorar, pues $L_{f+c}(g+d)=L_f g+d$ y el residuo se traslada por $c$.

El intercambio en §2, moviendo la fila de menor deriva sucesivamente hacia el interior, da para todo $i$
$$
 \begin{aligned}
  L_f L_{b_1}\cdots L_{b_{i-1}} b_i
     &= L_{D_1}\cdots L_{D_{i-1}}L_{C_{i-1}} b_i\\
     &= L_{D_1}\cdots L_{D_{i-1}}D_i .
 \end{aligned}
$$
Al reanclar todas las salidas obtenemos
$$
                ([L_f U_i(b)])_{1\le i\le k}
                        \ \stackrel{\rm ley}= U(b).
                  \tag{Fila común}
$$
Esto verifica también la proyección al borrar cualquier componente $j$. Si $j=k$ nada cambia. En otro caso, en la sublista desde $j+1$ aplicamos la identidad tomando la fila $f=b_j$. La sublista con $b_j$ ya aplicado y reanclada tiene la ley de esa construcción sin $b_j$, y es independiente de las filas $1,\ldots,j-1$. Restaurar estas filas exteriores y reanclar da la ley requerida, conjuntamente con las primeras $j-1$ componentes. Se itera para toda sublista.


## 4. Paso a la hoja de Airy y control del infinito

Volvemos a la varianza dos y los $b_i$ del §1. A cada $n$ grande asociamos las entradas de varianza uno
$$
        b_i^n(u)=\sqrt n\,u+n^{-1/6} b_i(n^{1/3}u/2),
      \qquad \lambda_i^n=\sqrt n+\tfrac12 a_i n^{1/6}>0.
$$
Las $\lambda_i^n$ son sus derivas. Los cambios comunes de escala y la función lineal añadida conmutan con $L$ en la forma
$$
           U_i(b^n)(u)=\sqrt n\,u+n^{-1/6}U_i(b)(n^{1/3}u/2).
$$
Sean $B_1,\ldots,B_n$ movimientos brownianos bilaterales estándar independientes e independientes de las entradas. La salida **sin reanclar** de las $n$ filas es
$$
 F_{i,n}(t)= L_{B_1}\cdots L_{B_n} U_i(b^n)(t)
   = \max_{u\le t}\big\{ U_i(b^n)(u) + B[(u,n)\to(t,1)]\big\}.
$$
El máximo browniano interior usa tiempos de salto ordenados, con coincidencias admitidas en los extremos. El despliegue de los supremos da esta igualdad y los máximos se alcanzan recursivamente por la condición de pendiente. Por (Fila común) iterada los incrementos de estas funciones tienen la misma ley conjunta que los de $U(b^n)$. En particular una entrada cualquiera de deriva $\lambda>0$ con incrementos brownianos de varianza uno, altura cero en cero e independiente de las filas tiene salida $F^\lambda$ con
$$
                          \mathbb E F^\lambda(t)=\lambda t+n/\lambda .
$$
Esto usa (Media de cola) en cada fila, sin separar la constante aleatoria de los incrementos del paso anterior por independencia.


Para $t_y=1+2y n^{-1/3}$ ponemos
$$
           X_{i,n}(y)=n^{1/6}\{F_{i,n}(t_y)-2\sqrt n-2y n^{1/6}\}.
$$
Por el cambio de tiempo y la estacionariedad conjunta de los incrementos de $U(b^n)$,
$$
                     ([X_{i,n}])_{i\le k}\ \stackrel{\rm ley}=U(b).
                 \tag{Exacta}
$$
En efecto, trasladar todos los movimientos de entrada y reanclarlos preserva su ley y conmuta con la construcción de $U$. El perfil de incrementos anclado en $1$ da así el mismo vector que el anclado en $0$, y $2yn^{1/6}$ descuenta la parte de deriva $\sqrt n$.

Si se restringe $u=2x n^{-1/3}$ a $|x|\le D$, para $D$ fijo, $y$ en una lista finita y $n$ grande, se toma el máximo de
$$
       U_i(b)(x)+ n^{1/6}\big\{
        B[(2x n^{-1/3},n)\to(t_y,1)]-2\sqrt n-2(y-x)n^{1/6}
                                      \big\}.
$$
Por [DOV, teorema 1.3](https://arxiv.org/pdf/1812.00309v7#page=4), el segundo sumando converge a $\mathcal L(x,0;y,1)$ en ley uniformemente en compactos, conjuntamente para toda la lista e independientemente de $b$. Esto da la convergencia de los máximos restringidos.

Para retirar el recorte en la componente $i$ usamos las dos entradas
$U_i(b^n)(u)\pm n^{1/6}u$ con las **mismas** filas.


Si algún ganador tiene $|u|>2Dn^{-1/3}$, en una de las dos inclinaciones la nueva salida, multiplicada por $n^{1/6}$, supera a la correspondiente salida original en más de $2D$. Esta última tiene disponible el competidor en cero, de valor sin multiplicar $Z_n(y)=B[(0,n)\to(t_y,1)]$. Para cada inclinación $\lambda=\sqrt n+\eta n^{1/6}$ con $\eta=a_i/2\pm1$ el exceso $n^{1/6}(F^\lambda(t_y)-Z_n(y))$ es no negativo, y su media está acotada a $y,a_i$ fijos. En efecto,
$$
 n^{1/6}\left(\lambda t_y+\frac n\lambda-2\sqrt n-2y n^{1/6}\right)
                 =\frac{\sqrt n}{\lambda}\eta^2+2y\eta .
$$
Por el mismo teorema 1.3, el error normalizado de $Z_n$ respecto del mismo centro es acotado en primera norma. Basta el acoplamiento de ese teorema en el punto $(0,y)$, con control exponencial del error, y el primer momento en (Par) de la referencia. Alternativamente se usa [DOV, teorema 2.5](https://arxiv.org/pdf/1812.00309v7#page=16) reescalando al tiempo $t_y$ y desarrollando la raíz de $t_y$ a primer orden.

Por Markov y unión sobre la lista finita, el costo de retirar el recorte es $O(D^{-1})$ uniformemente en $n$ suficientemente grande. En el límite se retira casi seguramente por (Global) y el crecimiento a lo sumo lineal de cada entrada.


Pasando al límite conjunto en cualquier lista de evaluaciones que incluya cero, (Exacta) da (Invariancia conjunta) para $s=1$ por continuidad y separabilidad. La escala $s^{-1/3}h(s^{2/3}x)$ cambia las derivas de entrada a $s^{1/3}a_i$ y conserva el orden. Por la escala del paisaje se obtiene la afirmación para todo $s>0$.

## 5. Sustituciones permitidas

Con $k=1$, $a_1=0$, se obtiene (Marginal-referencia) en 73. La cuenta de medias de ese capítulo vale sin cambios. Para $k$ arbitrario, la fórmula de $U_i$ desarrollando los máximos es la de (Horizonte) en 72 y la proyección a dos índices da (Pareja). La familia inicial completa es independiente del paisaje. El teorema identifica las leyes de salidas reancladas, sin afirmar su independencia de la altura en cero ni la preservación de la ley condicional dada la entrada. Para la prueba de 72 basta la ley de esas diferencias, junto a la independencia de los datos futuros. No se presupone ninguna ley límite de OSBD.

