# 050 · Variaciones del desplazamiento y el premio a lo largo del camino

14 de diciembre de 2026, versión 1. BD clásico lateral en la recta, relojes ordinarios de tasa uno. Usamos 001 v2 §1, 002 v2 §1, 035 v1 §§1,4–5, 037 v1 §5 y 047 v1 §1 para las escalas. El argumento de recorridos usa (203) y se detalla sin necesitar (283) ni (289). La consecuencia para todos los óptimos en la ventana de extremos usa (295) de 049 v1 §4 y (289) de 048 v1.

## 1. Resultado simultáneo

Mantenemos (168), (282) y las notaciones $r,c,\alpha,C_0,T,h,B,R,\theta,\xi,Z_p,E(\pi)$ de 049 §1. En particular $R=B/h$, $\theta=1/(2+\alpha)$. Tomamos un centro determinista $b$. Existe una variable $M\ge1$ con cola exponencial uniforme tal que para **toda** ruta en un subintervalo de $[0,T]$ con al menos uno de sus extremos en $|\xi-b|\le R$, y para cualquier familia de $n\ge1$ tramos ordenados $\pi_j$ de la ruta sin solaparse ni compartir marcas,
$$
 \begin{aligned}
    \sum_{j=1}^n |\Delta\xi(\pi_j)|
       &\le C R (M+E(\pi)) n^{1-2\theta},\\
    \sum_{j=1}^n |Z_r(\pi_j)|
       &\le C B (M+E(\pi)) n^{1-\theta}.
 \end{aligned}
 \tag{296}
$$
Los tramos pueden tener huecos entre ellos. La variable $M$ sirve para todas las elecciones posteriores. Las marcas que coinciden con los cortes se asignan con la convención de 049 §1.

Si $p>1/(2\theta)=1+\alpha/2$ y $q>1/\theta=2+\alpha$, esto da
$$
  \left(\sum_{j=1}^n|\Delta\xi(\pi_j)/R|^p\right)^{1/p}
    +\left(\sum_{j=1}^n |Z_r(\pi_j)/B|^q\right)^{1/q}
            \le C_{p,q}(M+E(\pi)).
 \tag{297}
$$
En efecto, entre los incrementos normalizados de la primera familia, el de puesto $j$ en orden decreciente de módulo es $\le C(M+E(\pi))j^{-2\theta}$ aplicando (296) a la subfamilia de los $j$ mayores en orden de tiempo. Para los premios se obtiene en su lugar $j^{-\theta}$. Se suman las potencias indicadas. En particular se controlan las variaciones de esos órdenes a lo largo de la ruta, para el desplazamiento transversal y el premio acumulado centrado. Los exponentes críticos mismos quedan en la forma de sumas de (296).

## 2. Celdas a la escala del número de tramos

Fijemos una potencia de dos $k\ge1$ con $\lambda=h k^\theta\le d_0$, para $d_0>0$ pequeño según el margen de pendientes. Sean
$$
       s=T/k,\qquad d=R k^{-2\theta}=C_0 s\lambda^\alpha,\qquad
               F=B k^{-\theta}=\lambda d=C_0 s\lambda^{1+\alpha}.
$$
Aquí $s\ge c_1\ell(T)^3$ y $F\ge c_2\ell(T)^3$ a $T$ grande, por $C_0 s\lambda^{2+\alpha}=\ell(T)^3$. En las $k$ losas deterministas de duración $s$ usaremos celdas con restricción $|\xi-b'|\le 3 A d$, donde $A\ge4$ será una constante grande. Se admiten tres precios $w=r,r+\lambda,r-\lambda$. Para cada uno $s|c_w-c|\le d$ si $c_w\in\partial v(w)$, por (282).

Para una celda fija la probabilidad de que alguna trayectoria dentro de ella, en algún subintervalo temporal, tenga $Z_w\ge K F$ para **alguno** de esos precios satisface
$$
                     \mathbb P(\text{exceso})\le C A e^{-a K}.
 \tag{298}
$$
En efecto para $H_s=(\ell(s)^3/(C_0s\lambda^\alpha))^{1/2}$ se tiene $1/s\le H_s\le \min(\lambda,(\ell(s)^3/(C_0 s))^\theta)$. A radio $u\ge H_s$ se usa $\mu([w-u,w+u])\le C_0(u+\lambda)^\alpha\le C C_0\lambda^\alpha(u/H_s)^\alpha$ de modo que se cumple (202). El radio de posición de (203) es $d$ y la altura correspondiente $\sqrt d\,\ell(s)^{3/2}\le F$. En la losa, trasladando el comienzo del tiempo, la franja entera de esa celda se cubre con $C A$ celdas de radio $d$ a cada nueva velocidad. Se aplica (203) según el extremo final y se suma. La prueba sirve para una parte restante de la losa tras un instante de parada, condicionalmente en el pasado, con celda de centro ya conocido. Se extiende con relojes frescos el período de prueba hasta duración $s$ desde la parada y se traslada el centro por la deriva de tiempo. Sólo se usan los nuevos relojes luego de la parada, estrictamente.

Elegimos $K=C_3\log(2+A)$ de modo que la cota de (298) sea $\le\epsilon$ con $\epsilon>0$ absoluta pequeña, por ejemplo $2^{-20}$. A $T$ grande $K F\ge1+|r|+d_0$. Para una lista fija ordenada de $N$ celdas en losas no decrecientes, con repeticiones permitidas, la probabilidad de conseguir en ellas $N$ excesos en sucesión cronológica sin compartir marcas es $\le\epsilon^N$. Como en 035 §4, se quitan las esperas de los extremos, lo cual aumenta el premio centrado. Se requieren marcas y se toma la primera hora de finalización posible para el exceso buscado, explorando desde la hora anterior o el comienzo de la nueva losa, lo que sea posterior. Es una parada por finitud de los sitios de cada celda y de las sublistas de marcas. Tomar la hora más temprana deja todos los excesos siguientes disponibles si la lista era realizable. Inducción con (298) da la cota, sin condicionar en celdas elegidas por una ruta óptima.

## 3. Codificar las salidas

Partimos del extremo de la ruta que está en la franja de §1 y avanzamos hacia el otro, en cualquiera de los dos sentidos de tiempo. Tomamos como primer centro el punto más próximo de la red $b+2 A d\,\mathbb Z$ en la coordenada $\xi$, a distancia $\le A d$. Luego seguimos hasta la primera de las tres posibilidades siguientes.

* Si la distancia al centro llega a $2 A d$ o supera ese valor en un salto, cerramos la pieza y desplazamos el centro $2 A d$ en el sentido de la salida.
* Al alcanzar una frontera de losas cerramos la pieza y reiniciamos en el punto de la misma red más cercano al corte. El centro se mantiene o cambia en un paso de red.
* Al terminar la ruta cerramos lo que resta.

Si hay coincidencia con una salida espacial se aplica primero esa salida. Al cruzar una marca se conserva el punto del lado recorrido y el del lado que queda por recorrer, asignando el salto sólo a la pieza que acaba de pasar por él. Al reiniciar tras una salida puramente espacial la distancia es $\le1$. Se forman así, con $m$ salidas espaciales, a lo sumo $m+k+1$ piezas de trayecto, cada una dentro de la celda con su centro de inicio. En toda pieza que produce salida espacial, el cambio de $\xi$ tiene módulo $\ge A d$. La cantidad de salidas es finita por la longitud finita de las listas y la variación del desplazamiento continuo de la referencia.

La cantidad de listas posibles de celdas, contadas en el orden temporal ordinario, está acotada por
$$
                           C k^3 C_4^{m+k+1}
 \tag{299}
$$
con $C_4$ absoluto. Se eligen el sentido, la losa inicial y el primer centro entre $\le C(1+R/d)\le C(1+k)$ posibilidades para este último. En cada paso basta especificar salida espacial de uno de los signos, cambio temporal con uno de tres movimientos de centro o final. Las coincidencias en una frontera pueden codificarse por dos pasos. No se especifican las horas de corte. Cuando el avance fue hacia atrás se lee después la lista de celdas en orden inverso para aplicar §2.

Para cada lista consideremos el mayor número $N$ de excesos de nivel $KF$ que se pueden realizar con una cantidad arbitraria asignada a cada pieza, respetando el orden de la lista y las marcas disjuntas. Para tener al menos $n'$ basta buscar exactamente $n'$ en ese orden. El número de asignaciones es $\le2^{n'+m+k+2}$ por las composiciones débiles. Usando (299) y la probabilidad de §2, se obtiene con una variable $X\ge1$ de cola exponencial uniforme, simultáneamente para todas esas listas y escalas,
$$
                                N\le C_5(m+k+X).
 \tag{300}
$$
En efecto para el umbral $n'=\lceil C_5(m+k+x)\rceil$ el coste de unir se acota por la suma en $k,m$ de
$$
               C k^3 (2 C_4)^{m+k+2}(2\epsilon)^{n'} .
$$
Se escoge $C_5$ absoluto grande y la suma queda acotada por $C e^{-a' x}$. Los excesos se prueban en intervalos no solapados, aunque no se exige que pertenezcan a un mismo camino. La cota se aplica en particular a los de la ruta que determina las salidas.

## 4. Sumar pérdidas y variaciones

En cada pieza de salida usamos el precio $w=r+\lambda$ o $r-\lambda$ del signo de su desplazamiento transversal leído de pasado a futuro. La resta de precios y (282) dan
$$
                Z_r\le Z_w-\lambda A d+C_0s\lambda^{1+\alpha}
                               = Z_w-(A-1)F .
$$
En las demás piezas usamos $w=r$. Dentro de cada una se corta sucesivamente cuando $Z_w$ desde el corte anterior alcanza $K F$. La deriva entre marcas es negativa y el exceso en el salto es $\le1+|w|\le K F$. Así su premio centrado es $\le (2N_j+1)K F$, donde $N_j$ es la cantidad de excesos completos extraídos. Esta descomposición se realiza con el ambiente ya conocido. La suma de $N_j$ es $\le N$ de (300). Resulta, con $C_6$ absoluto,
$$
                -E(\pi)B\le Z_r(\pi)
                \le C_6 K F(m+k+X)-(A-1)m F .
$$
Fijamos $A$ suficientemente grande para que $C_6 K\le(A-1)/2$, posible por la elección de $K$. Deducimos
$$
                      m\le C(k+X+E(\pi) k^\theta).
 \tag{301}
$$

Tomemos ahora $n\le k$ y la partición de toda la ruta por los tramos de interés y sus complementarios. La refinamos por las piezas anteriores. Hay $\le C(k+m)$ trozos. Cada cambio de $\xi$ tiene módulo $\le6 A d$ en un trozo, lo que da para la primera suma de (296) la cota $C d(k+m)$. Para la segunda, en todos los trozos usamos **ahora** el precio $r$. Cada parte positiva del premio se acota por $(2N'_j+1)K F$ cortando como antes. La suma de los nuevos $N'_j$ también se acota por (300), que no fijó los precios ni el número de excesos por pieza. La suma de valores absolutos en la partición entera es dos veces la suma de las partes positivas menos $Z_r(\pi)$, por aditividad. Queda la cota $C F(k+m+X)+E(\pi)B$. Se usa (301). Con $k$ la menor potencia de dos $\ge n$ se obtienen ambas cotas de (296) mientras $h k^\theta\le d_0$.

Para los $k$ restantes, $n\ge c_7 T/\ell(T)^3$, de modo que $R n^{1-2\theta}$ y $B n^{1-\theta}$ son ambos al menos una constante por $T$. Las dos sumas se acotan por una constante multiplicada por la suma de $T$ y la cantidad total de marcas usadas en la ruta. Por 001 §1 la probabilidad de que haya alguna ruta de §1 con al menos $l$ marcas es $\le C(1+T)3^l T^l/l!$. El extremo controlado está entre $O(1+T)$ sitios y se puede esperar en la parte sobrante del intervalo completo. Se enumeran las listas desde ese extremo en el sentido correspondiente. Esto da el coste $T$ por una variable de cola exponencial uniforme y termina la prueba de (296).

En particular mediante (295) y (289) las cotas (296)–(297) valen para todos los óptimos de la caja de 048, reemplazando $M+E(\pi)$ por una sola variable de todas las normas fijas acotadas. Para casi toda pendiente interior los umbrales de las variaciones son $3/2$ y $3$ para posición y premio respectivamente. Son umbrales de la cota superior, sin afirmar que se alcancen como exponentes de una ley límite.
