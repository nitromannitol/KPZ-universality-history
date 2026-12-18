# 059 · Coste de atravesar una franja determinista

14 de diciembre de 2026, versión 1. Relojes ordinarios independientes de tasa uno, BD bilateral de adhesión lateral. Usamos 001 v2 §§1–3, 002 v2 §1, 056 v1 §§1–4 y la bisección de 058 v1 §§3–4. Fijamos los compactos y los parámetros de (282) como en 056, en particular $r\ne0$, $c=v'(r)$, $\theta=1/(2+\alpha)$. Todas las constantes son uniformes dados esos datos. Sean $B_l=(C_0l)^\theta$ y $Q_l=B_l/\delta_l$ con la mayor raíz de 056 §2, para duraciones reales grandes. Por (336) y el argumento de 058 §3, si $l_0\le l\le s$ y $l_0$ es suficientemente grande,
$$
   c_1 l^{(1+2\theta)/3}\le Q_l\le B_l^2,\qquad
           l/s\le Q_l/Q_s\le(l/s)^\theta .
 \tag{354}
$$
En la primera cota se usa $\delta_l\le C(B_l/l)^{1/3}$ y en la última $\delta_l\ge\delta_s$. En particular $Q_l\ge c_1\sqrt l$.

## 1. Enunciado

Sean $s\ge s_0$ para $s_0$ suficientemente grande, $n$ potencia de dos incluido uno, $t=ns$. Tomemos una recta real $f$ determinista de pendiente $u$, una semianchura $W$ y los sitios enteros más próximos a $f(0),f(t)$ como origen y destino, con redondeo fijo, por ejemplo hacia abajo en los empates. Su desplazamiento es $m$. Suponemos
$$
       |u-c|\le\epsilon Q_s/s,\qquad C_* Q_s\le W\le t
$$
para $\epsilon>0$ suficientemente pequeño y $C_*$ suficientemente grande. Sólo admitimos caminos que permanecen en $|i-f(a)|\le W$ a cada tiempo $a$ de la losa, contando ambos lados de cada salto. El premio $H_W$ desde la semilla cero en el origen es $-\infty$ en falta de acceso. Para $A\ge A_0$ se tiene
$$
 \mathbb P\{H_W+rm-tv(r)<-A n B_s\}
      \le C e^{-d A n}+C(1+t)^2e^{-d W}.
 \tag{355}
$$
El premio restringido se mide con los relojes de esa región determinista. Dos franjas disjuntas en cada tiempo tienen premios independientes. El tratamiento separado del segundo término permite usar anchuras $Q_s$ menores que $s/B_s$.

## 2. Acceso y restricción a escalas pequeñas

En un subintervalo de longitud $l$ siempre imponemos los dos sitios redondeados de $f$ y escribimos $m_l$ para su desplazamiento. Se usan el mismo tubo y la misma ley de relojes. En cualquier longitud $l\ge l_0$, el fallo de acceso restringido tiene probabilidad
$$
               \le C(1+l)\exp(-d\min(l,W)).
 \tag{356}
$$
En efecto, por el margen de las direcciones, $|u|$ está separado de uno. Dividimos la losa en $\lceil 8l/W\rceil$ partes iguales. Su duración $l'$ está entre $\min(l,W)/9$ y $W/8$. Para $l_0,s_0$ grandes el desplazamiento de cada pieza, incluidos los redondeos, tiene módulo $\le(1-d_0)l'$ para algún $d_0>0$. La ruta monótona que salta al vecino en su primera marca disponible llega antes del final de cada pieza salvo fallo $\le C e^{-d l'}$ por (10). Hasta el final espera en el destino de la pieza. La ruta permanece entre los dos sitios, a distancia a lo sumo $1+l'$ de $f$. Sumamos las cotas.

Para $l_0\le l\le s$ vale $|m_l-cl|\le1+\epsilon Q_l\le Q_l/64$ por (354). En este rango, en acceso, todos los óptimos irrestrictos permanecen a distancia $a Q_l$ de $f$ salvo en un suceso de probabilidad $\le C_p a^{-p}$ para cada $p$ y $a\ge1$. Precisamos la justificación, pues (339) enuncia la cota de premios. Con $z$ a medio camino hacia la raíz mayor y paso $\delta_l/4$ se tiene $B'\le C B_l$, $l|c_z-c|\le4Q_l$ como en 056 §3. El déficit al precio $z$ en acceso es $\le C B_l$ más el déficit a precio $r$ por convexidad y la banda de $m_l$. Por (339) excede $C' a B_l$ con probabilidad $\le C_p a^{-p}$. En el complemento se usa (335) para la recta con parámetro $C'a B_l/B'\ge1$. El radio de exclusión es $C''a Q_l$, y el cambio al eje $f$ cuesta $\le C Q_l$. Renombramos $a$.

Sea en cada intervalo
$$
              D_l=(l v(r)-r m_l-H_{W,l}^+)^+,
$$
donde el piso cero se toma sólo al leer su propio premio restringido. Así $D_l\le C l$. Afirmamos que
$$
          \|D_l/B_l\|_p\le C_p\qquad(l_0\le l\le s).
 \tag{357}
$$
Para $y\ge1$ con $y B_l\le C l$ partimos en $N=\lceil y\rceil$ tramos de duración $b=l/N\ge c_2 l^\theta$. Para $l$ suficientemente grande se tiene $b\ge l_0$. Por (10) y el control anterior de óptimos, la probabilidad de que algún tramo carezca de acceso irrestricto o de que algún óptimo en acceso salga del tubo es a lo sumo
$$
       C N e^{-d b}+C_j N (Q_b/W)^j
              \le C N e^{-d b}+C'_j N^{1-j\theta}.
$$
Fuera de ese fallo concatenamos y acotamos $D_l$ por la suma de los déficits irrestrictos con piso al leer en cada tramo. La suma tiene norma $j$ a lo sumo $C_j N B_b=C_j N^{1-\theta} B_l$ por (339). La probabilidad de que supere $y B_l$ es $\le C'_j N^{-j\theta}$. En conjunto se obtienen colas de todo orden polinómico, pues $b\ge c_2 l^\theta$ y $N\le C' l^{1-\theta}$. Las duraciones acotadas se tratan con $D_l\le C l$. Esto prueba (357).

## 3. Bisección con accesos largos asegurados

Bisecamos la duración $t$ hasta llegar a longitudes en $[l_0,2l_0)$, por lo que $s$ aparece en el árbol. En cada nodo $I$ de longitud $l$ definimos $G_I$ como el acceso restringido en cada nodo de longitud $\ge W$ del subárbol, incluido $I$ si corresponde. Por (356) la probabilidad de fallo de $G$ para el árbol entero es $\le C(1+t)^2 e^{-d W}$, pues hay $O(1+t)$ nodos. Para $l\le s$ probamos por inducción
$$
             \mathbb E[{\bf1}_{G_I} e^{\lambda D_l/B_l}]\le2
 \tag{358}
$$
con $\lambda>0$ fijo pequeño.

Si las dos hijas tienen acceso, $D_l$ no supera la suma de sus déficits y $G_I$ implica ambos sucesos de las hijas. Para una hija $J$ con $Z=D_{l/2}/B_{l/2}$ y $\gamma=2^{-\theta}$ la hipótesis inductiva y (357) dan
$$
   \mathbb E[{\bf1}_{G_J} e^{\gamma\lambda Z}]
       \le1+\gamma\lambda \|Z\|_{1/(1-\gamma)}
                   (\mathbb E[{\bf1}_{G_J}e^{\lambda Z}])^\gamma
       \le1+C\lambda .
$$
Las dos hijas se miden en relojes independientes. Si alguna falla el acceso en $G_I$, ha de ser $l/2<W$, con probabilidad de fallo $\le C e^{-d' l}$ por (356), disminuyendo el exponente. La cota para el nuevo momento es por tanto
$$
               (1+C\lambda)^2+C e^{-d' l+C\lambda l/B_l}.
$$
Como en (350), se fija un umbral grande y luego $\lambda$ pequeño para obtener (358) por encima del umbral y también por debajo usando la cota determinista.

En duraciones superiores a $s$ dejamos fijo el exponente $\lambda/B_s$. Si la cota del momento con indicador de cada hija es $M\ge1$, en la madre de longitud $l$ es a lo sumo
$$
               M^2+C e^{-d'l+C\lambda l/B_s}\le (1+C) M^2,
$$
reduciendo $\lambda$ si hace falta. La iteración desde (358) entrega
$$
            \mathbb E[{\bf1}_G e^{\lambda D_t/B_s}]\le e^{C_2 n}.
 \tag{359}
$$
Como $W\le t$, en $G$ el premio final es accesible y coincide con su lectura de piso cero. Markov con $A\ge2 C_2/\lambda$ y la cota de $\mathbb P(G^c)$ prueban (355). No se ha condicionado ninguna ley de relojes en una ruta óptima ni en el éxito de las restricciones.
