# Pruebas exactas para las diferencias de la hoja de Airy

**15 de diciembre de 2026. Objetivo B.** Para un número finito de orígenes y una lista de intervalos deterministas, las pruebas superiores sobre las diferencias de perfiles se pueden escribir exactamente como intersecciones numerables de pruebas inferiores sobre la primera curva. Las posiciones de estas últimas pruebas se leen en el exterior. No se necesita una elección de profundidad finita para aproximar los valores de última pasada en probabilidad.

## 1. Una operación determinista

Sea $I$ un intervalo compacto y sean $F_n$ funciones reales continuas en $I$. Supongamos que $\limsup_n\sup_I F_n<+\infty$. Hay una lista numerable de puntos y niveles $(z_j,d_j)$ en $I\times\mathbb R$, posiblemente vacía, medible en la sucesión de funciones, tal que para toda $f\in C(I)$
$$
   \boxed{\displaystyle
       \limsup_n\sup_I(F_n-f)=\sup_j(d_j-f(z_j)).}                   \tag{1}
$$
Se admite $-\infty$ en ambos lados y el supremo vacío vale $-\infty$.

En cada intervalo cerrado $B$ de cada partición diádica de $I$ tomamos $d_B=\limsup_n \max_B F_n$. Si vale $-\infty$ se omite. En otro caso elegimos recursivamente los primeros índices estrictamente crecientes $n_k$ con $|\max_B F_{n_k}-d_B|<1/k$. Sean $u_k$ los puntos más a izquierda que realizan esos máximos y $z_B=\liminf_k u_k$. Estos datos son medibles, pues la comparación del máximo hasta un punto con el máximo total detecta si se alcanzó ya el primer maximizador. Una subsucesión que converge a $z_B$ da $d_B-f(z_B)\le\limsup_n\sup_I(F_n-f)$. A la inversa, para cada partición finita el límite superior del máximo coincide con el máximo de los límites superiores en sus celdas. En cada una el valor es a lo sumo $d_B-f(z_B)+\operatorname{osc}_B f$ si se retuvo y $-\infty$ si se omitió. Al refinar se anula el error. Esto prueba (1), incluso en un intervalo puntual tomando su única celda. Se puede omitir cualquier prefijo finito de la sucesión.

## 2. Los niveles y el exterior

Tomamos la hoja estándar $S$ con $H=S(0,\cdot)$ y usamos con el ensamble parabólico de Airy $\mathcal A$ el acoplamiento bilateral del teorema 14.2 de Dauvergne y Virág citado abajo. En él $\mathcal A_1=H$. Fijamos una unión finita $J$ de intervalos cerrados acotados disjuntos. El exterior consta de todas las líneas inferiores y de $H$ fuera de los interiores de esos intervalos, con sus extremos. Para $a\in\mathbb R$ sea
$$
                     M_a(t)=S(a,t)-H(t).
$$
Si $a>0$ se recorre el tiempo espacial de izquierda a derecha. Si $a<0$ se refleja antes la variable de lectura. En lo que sigue $r\le t$ en el sentido de lectura designa el intervalo recorrido desde $r$ hasta $t$. Escribimos primero la prueba con $a>0$.

El insumo es [Dauvergne y Virág v4, teorema 14.2, (14.3)–(14.4) y final de la prueba](https://arxiv.org/pdf/2104.08210v4#page=108). Usamos el argumento de la línea interior N340, `lecturas/potencia_matriz.md` 8a0facb392489219 §7 de [393, §1], verificado en LZ6. Allí se recuperan niveles absolutos y se propagan en el exterior, y las pruebas de los máximos corridos usan aproximaciones. A continuación aplicamos (1) para obtener una descripción exacta.

Para todo $a$ determinista y cada conjunto numerable determinista de puntos de lectura se tiene, casi seguramente, lo siguiente.

* En un punto $t_0$ anterior a todas las ventanas y puntos considerados, si existe, $M_a(t_0)$ es exterior.
* Para cada par $r\le t$ de los puntos, admitiendo $t_0$ como primer punto, existen posiciones $z_j\in[r,t]$ y niveles reales $e_j$, en lista numerable exterior, tales que
$$
           M_a(t)=\max\{ M_a(r),\ \sup_j(e_j-H(z_j))\}.               \tag{2}
$$
Si no existe un punto anterior para toda la lista, la afirmación se lee para cada par usando un punto anterior propio. En particular para $[r,t]$ exterior, el segundo argumento de (2) es exterior. Para $a=0$ se usa la lista vacía.

Elegimos $t_0$ racional suficientemente a izquierda. Para $a>0$ racional, desde $(-\sqrt{n/(2a)},n)$ consideramos la última pasada hasta $(x,2)$, de valor $Y_n(x)$, y hasta $(u,1)$, de valor $H(u)+D_n(u)$. Entonces
$$
          D_n(u)=\sup_{-\sqrt{n/(2a)}\le x\le u}(Y_n(x)-H(x)).
$$
Se separa el salto final desde la segunda línea permitiendo tramos de duración cero. En cualquier compacto para $n$ suficientemente grande $Y_n$ es continua, por continuidad de las curvas y parametrización de las particiones por un simplex fijo. Se lee sólo en las líneas inferiores. Por (14.3) de la fuente externa los incrementos desde $t_0$ de $D_n$ se estabilizan en los de $M_a$ en toda pareja racional. Por monotonía y continuidad del límite convergen también para cada posición real.

Además, con $m_0=\mathbb E H(0)$,
$$
     S(a,t_0)=m_0+\lim_{N\to\infty}\frac1N
       \sum_{k=1}^N\{S(a,t_0)-S(a,-k)-(-k-a)^2\}.
$$
En efecto la curva compensada $S(a,x)+(x-a)^2$ es estacionaria y mezclante por el final de la prueba citada, y se aplica el teorema ergódico a la traslación por $-1$. Se pueden omitir los primeros términos con $-k>t_0$. Las diferencias restantes se leen en (14.3) sin usar $H$ a derecha de $t_0$. Por tanto $M_a(t_0)$ es exterior, también para $a$ real positivo por continuidad.

## 3. Obtener las posiciones de lectura

Sea primero $a>0$ racional. En $[r,t]$ aplicamos (1) a $F_n=Y_n-D_n(t_0)$, exterior. Para $t_0\le r\le t$ se cumple
$$
   D_n(t)-D_n(t_0)=\max\left\{
   D_n(r)-D_n(t_0),\ \sup_{[r,t]}(F_n-H)\right\}.
$$
Casi seguramente, por convergencia del lado izquierdo y acotación de $H$ en ese intervalo la hipótesis de (1) se cumple. Esta condición se lee en el exterior y podemos fijar listas vacías en el fallo nulo. Tomando límite superior se obtiene
$$
 M_a(t)-M_a(t_0)=
     \max\left\{M_a(r)-M_a(t_0),\ \sup_j(d_{a,j}-H(z_{a,j}))\right\}.
                                                                    \tag{3}
$$
En particular se evita intercambiar el límite y el supremo puntual en $x$.

Para cualquier $a>0$, escogemos $a_n$ racionales positivos crecientes a $a$. Por cruce, para $u\ge t_0$ se tiene
$$
  M_a(u)-M_a(t_0)=\sup_n\{M_{a_n}(u)-M_{a_n}(t_0)\},
$$
pues los incrementos de $S(a,\cdot)$ son no decrecientes en $a$ y la hoja es continua. Tomar el supremo en (3) y después sumar $M_a(t_0)$ da (2) con la unión de las listas y niveles $e_{n,j}=M_a(t_0)+d_{a_n,j}$. La trayectoria $H$ es la misma en todas esas expresiones.

Para $a<0$ se aplica el segundo renglón de (14.3) de la fuente externa. Se usa el mismo ensamble con todas las abscisas reflejadas y la misma altura de cada línea en el punto correspondiente. El promedio que determina el nivel exterior se hace ahora hacia $+\infty$ en la coordenada original. Se vuelve a (2) con el mismo signo delante de $H$. Se pueden cumplir simultáneamente todas las identidades pedidas para conjuntos numerables deterministas de orígenes y de observaciones, incluidas las posiciones deterministas de los extremos. Tras una traslación común al origen base y la escala espacial $s^{2/3}$ y vertical $s^{1/3}$ para duración $s$, sólo se transforman posiciones y niveles. Los enunciados valen igualmente en esas coordenadas.

En particular, para cualquier posición determinista $t$, desde un punto $t_0$ que precede al punto y a todas las ventanas en el sentido de lectura, para niveles fijos o exteriores exigir $M_a(t)\le u$ equivale a una condición exterior y una familia numerable de cotas
$$
                         H(z_j)\ge e_j-u .                          \tag{4}
$$
Los puntos exteriores pueden decidirse por separado. Para cualquier conjunto finito de valores de $M_a$, aun con los dos sentidos, sus respectivas cotas superiores son por tanto pruebas simultáneas por debajo de una sola curva, a cualquier nivel y admitiendo igualdades. El conjunto de probabilidad plena se fija antes de elegir los niveles. Se admiten como parámetros adicionales después de condicionar. Si un nivel depende del interior, queda la identidad puntual, sin la afirmación de mensurabilidad exterior para ese umbral. La afirmación es sobre la ley verdadera del ensamble. Si se expande luego un peso en una medida auxiliar, se expande la prueba de (4) ya obtenida, sin postular que esa medida genere otra hoja de Airy. $\square$
