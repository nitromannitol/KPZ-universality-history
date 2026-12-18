# Separación de dos óptimos que no se tocan

## 1. Cota uniforme hasta una escala de potencia

Suponemos (CU) en un compacto interior y usamos $R=\tau T^{2/3}$, $c=v'(\rho)$. Dado $0<\epsilon<1$, existe $a>0$ tal que para $0<r<1/2$, $T\ge r^{-100}$ se cumple lo siguiente. Damos dos listas deterministas no vacías de orígenes y destinos en
$$
            |i|\le r^{-a} R,\qquad |j-cT|\le r^{-a} R,
$$
respectivamente, y asignamos un precio inicial y otro terminal, ambos reales arbitrarios. Consultamos el máximo de la suma de esos dos precios y el premio centrado de OSBD entre las puntas, con $-\infty$ sin acceso. Consideremos estos sucesos conjuntos.

* Existe un óptimo $\pi$ de valor finito de la consulta, con acceso, y a su izquierda una trayectoria $\pi'$ óptima entre sus propias puntas, que pueden ser cualesquiera en las ventanas exhibidas. Se exige disjunción en posiciones en todo $[0,T]$.
* En algún tiempo de $[r^a T,(1-r^a)T]$ la separación es $\le r^2 R$.

Se incluyen las lecturas laterales en todas las marcas. Para la probabilidad de este evento vale
$$
                         \boxed{\mathbb P\le C_\epsilon r^{2-\epsilon}.}
 \tag{Repulsion}
$$
La cota es uniforme sobre las listas, los precios y la pendiente. No se cobra por seleccionar óptimos entre los empates. La trayectoria izquierda puede tener puntas elegidas a partir de los mismos relojes. Las dos listas de la consulta derecha deben darse antes de ensayar la losa, con precios aditivos de las dos puntas. En particular se admite el destino único.

## 2. Centros deterministas

Probamos primero la cota para $r=\lambda^m$, $\lambda=2^{-J}$ con $J$ suficientemente grande fijo y $m$ grande. Elegimos $\epsilon_0>0$ en (Anillo) de [anillo](anillo.md) y $\beta>0$ en [centro](centro.md) para que
$$
                    (7-\epsilon_0)(1-\beta)>7-\epsilon/4 .
$$
Elegimos $\zeta$ para ese anillo, luego $\xi$ como en [centro §2](centro.md), y $a$ suficientemente pequeño allí, con $a<\epsilon/4$. Tomamos $p=12$ en los fallos. Se fija $J$ suficientemente grande para todos esos usos y $2\le\lambda^{-\epsilon/4}$. Luego $S_N=r^3T$ supera todos los umbrales a razón $\lambda$ fija al tomar $m$ grande.

Bajo (ModuloPreliminar) de [radios](radios.md), si el suceso ocurre, hay un centro determinista $(x_*,s_*)$ de la siguiente lista para el que las dos trayectorias cumplen la proximidad de [centro §1](centro.md). Se toma $s_*$ múltiplo de $r^3 T$ a distancia $\le r^3 T$ del tiempo de la prueba, y $x_*-cs_*$ en una malla de paso $r^2 R$ en radio $C r^{-a}R$ de modo que $x_*$ esté a distancia $\le r^2 R$ de $\pi(s_*)$. Ambas trayectorias están a distancia $\le C_0 r^{-a}W_N$ de esa fila a ese tiempo, porque $W_N=r^2 R$. Se incluyen sólo los centros cuya ventana de radio temporal $S_{l_0}$ queda en $[0,T]$. Es suficiente porque $S_{l_0}\le r^{2a}T$ y $r^a-r^3\ge r^{2a}$ para $r$ pequeño. La lista tiene a lo sumo $C r^{-5-a}$ elementos.

Fijamos uno de esos centros. Con los éxitos de [centro](centro.md), en al menos $(1-\beta)m$ anillos, para las dos trayectorias valen las restricciones de radio en ambas caras y para la derecha vale (PrecioCentro). No hemos condicionado en estos éxitos. Su costo de excepción por centro es $\le C r^{12}$.


## 3. Consultas desde los dos exteriores

Para $l=3Jk\ge l_0$, $h=l+3J\le N$, revelamos todos los relojes en $[0,T]$ fuera de $[s_*-S_l,s_*+S_l]$. Calculamos dos listas de precios en las fronteras de este intervalo. En la primera tomamos el máximo desde los datos iniciales de la consulta derecha por el tramo ya revelado de la izquierda temporal. En la segunda tomamos el máximo hasta los datos terminales por el tramo revelado a la derecha temporal. Siempre usamos el mismo precio centrado en sentido físico. En ambas se retienen sólo los precios finitos en el radio $D W_l$, con $D=\lambda^{-\zeta}$. Dividimos por $B_l$ para el ensayo de [anillo](anillo.md) a escala $S_l$. Definimos un suceso $E_k$ que pide el ensayo completo y que las dos listas sean no vacías. Si falta acceso entre la semilla auxiliar y el extremo izquierdo, o desde los precios retenidos al derecho, añadimos ese fallo de acceso a $E_k$ siempre que las listas sean no vacías. Su costo condicional extra es $\le C_D e^{-d S_l}$ por la dirección interior y los radios fijos a $\lambda$ fijo. Por ello
$$
            \mathbb P(E_k\mid\text{exteriores revelados})
                                   \le 2\lambda^{7-\epsilon_0}.
 \tag{PruebaExterior}
$$
Para índices anteriores al rango ponemos $E_k=\varnothing$.

Comprobamos la necesidad de $E_k$ en cada anillo bueno del §2. La trayectoria derecha $\pi$ certifica que ambas listas son no vacías. Por optimalidad, en cada franja su segmento es óptimo desde el correspondiente precio recortado hasta su posición en la frontera interior. La trayectoria izquierda $\pi'$ es óptima en la franja entre las filas que visita. En las dos orientaciones su posición en el borde exterior está a la derecha de la semilla auxiliar y su posición interior está a la derecha de la punta izquierda redondeada de $I$ en el ensayo. Las dos posiciones interiores de $\pi$ están a la izquierda de las puntas derechas redondeadas. Esto usa el margen $D W_h$ frente a $2D W_h$, donde $W_h=\lambda^2 W_l$, y $W_h\to\infty$ uniformemente. En acceso, el inferior auxiliar queda a la izquierda de $\pi'$ en sentido amplio por mínimo y máximo entre puntas ordenadas. El superior hacia la punta derecha de $I$ está a la derecha de $\pi$ en sentido amplio por el mismo argumento para una entrada común, reordenando los dos orígenes y sus precios. Como $\pi',\pi$ están estrictamente ordenadas, se obtienen los dos pares disjuntos.

Queda la condición de máximo. Sea $M$ el valor máximo de la consulta derecha antes de normalizar. Por los dos segmentos que usa $\pi$,
$$
          M\le B_l(\sup_I F_1+\sup_I F_2)+\mathcal H_{\rm camino}.
$$
Para cada $|v|\le 2$ con las dos conexiones finitas podemos concatenar en las fronteras interiores los óptimos desde los precios recortados y el puente diagonal de [centro §1](centro.md). Así
$$
       M\ge B_l(F_1(v)+F_2(v))+\mathcal H_{\rm diagonal}(v).
$$
Los términos con algún valor $-\infty$ se omiten. (PrecioCentro) da (ComparacionCentral). Se ha probado una inclusión en $E_k$ mediante un control del centro, pero $E_k$ en sí no consulta los relojes de ese centro.

## 4. Iteración y exponentes

El suceso $E_k$ es medible en los exteriores revelados para $k+1$. Los instantes de los cortes son deterministas y no tienen marcas casi seguramente. Por (PruebaExterior) y la torre la probabilidad de los éxitos en cualquier lista determinista de $q$ anillos es $\le (2\lambda^{7-\epsilon_0})^q$. Para cubrir la selección aleatoria de los anillos buenos se paga $2^m$. La probabilidad de que se cumpla la prueba en al menos $(1-\beta)m$ anillos es a lo sumo
$$
        2^m(2\lambda^{7-\epsilon_0})^{(1-\beta)m}
                    \le r^{7-3\epsilon/4}.
$$
Unir sobre los centros con los costos de §2 y usar $a<\epsilon/4$ prueba (Repulsion) en la sucesión indicada.

Para $r$ cualquiera redondeamos hacia arriba a $r'\in[r,r/\lambda)$ de la sucesión, absorbiendo los tamaños acotados. Se puede fijar el exponente final de margen en la mitad del probado en la sucesión. Para $r$ suficientemente pequeño las ventanas pedidas con ese nuevo exponente caben en las de $r'$ con el exponente anterior y el intervalo temporal pedido también está incluido. El umbral de separación sólo aumenta y $T\ge (r')^{-100}$. Como $\lambda$ es fija queda (Repulsion) para todo $r$.

