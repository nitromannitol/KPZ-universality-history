# Cuántas regiones de una losa hay que renovar

## 1. Parámetros y conclusión condicional

Fijamos $0<\nu<1$ y $0<\epsilon<1/2$. Sea $A=A(\epsilon)$ de [franjas](franjas.md). Tomamos
$$
  \eta=\min((1-\nu)/64,\nu/2),\qquad
  0<r<\min(\nu,\eta)/(10 A),\qquad
  0<\alpha<r/100 .
$$
Sea $B=T^{1/3}$, $Q=|\theta|B$ con $0<|\theta|\le\pi$, $Q$ grande. En el máximo $M$ de [valor](valor.md) se admite radio $D\le Q^\alpha$. Escribimos $X=i-x_0-ct$ como en [franjas](franjas.md). Fijemos una losa $[t,t+s]$ con
$$
            T/3\le t\le 2T/3,\qquad s=T Q^{-3\nu},
                 \qquad b=s^{1/3}=B Q^{-\nu}.
$$
Sea $\mathcal E$ la información de los relojes anteriores y posteriores a esa losa, sin incluir ninguno de los de su interior. Usamos la convención de fase nula para $-\infty$.

Para todo $p>0$ hay $d>0$ tal que
$$
   \boxed{\displaystyle
     \mathbb P\left\{\left|\mathbb E(e^{i\theta M}\mid\mathcal E)\right|
                                      >1-d\right\}\le C_p Q^{-p}.}
 \tag{Renovacion}
$$
Las constantes admiten uniformidad en $t$, los precios y el compacto interior. La falta de uniformidad en $p$ de la separación $d$ será inocua. La prueba usa un número **acotado independientemente de $Q$** de regiones candidatas, a las que se aplica (Fase) de [fase](fase.md).

## 2. Parejas elegibles por el exterior

En $t,t+s$ calculamos por optimización los precios $f',g'$ con el exterior, acumulando los precios centrados en los tramos exteriores. Consideramos las parejas de filas con ambos datos finitos,
$$
          |X_1|, |X_2|\le C_0 Q^\alpha B^2,\qquad
                  |X_2-X_1|\le C_0 Q^\alpha b^2 .
 \tag{Admisibles}
$$
Fuera de costo rápido todo ganador es real y pasa por una pareja así para $C_0$ fijo grande. Esto se sigue de (PisoCaja) en las puntas y de (Cuerdas) de [cuerdas](cuerdas.md) con $\gamma=\alpha$, $\omega=(1-\nu)/2$, $d=3$ en esa nota. Se usa $b\ge Q^{1-\nu}/\pi$.

Entre todas las parejas de (Admisibles) hay acceso y el premio centrado de la losa está en $[-C_1 Q^{2\alpha}b,C_1 Q^{2\alpha}b]$, salvo costo rápido. Basta (PisoCaja) y (TechoRecta) de [techos](../cuantitativo/techos.md) trasladando por celdas de ancho $b^2$ en la primera cara, con una unión sobre $O(1+Q^{\alpha+2\nu})$ celdas. Para este hecho no se usan los precios.

Llamamos elegibles a las parejas de (Admisibles) con $f'+g'$ a distancia $\le 2 C_1 Q^{2\alpha}b$ del máximo sobre esas parejas. El conjunto es medible en $\mathcal E$. En el éxito contiene las puntas de la losa de todo ganador. Además cada pareja elegible se realiza en algún candidato de la losa **completa** de duración $T$ con tolerancia
$$
                         h=4C_1 Q^{2\alpha} b.
$$
Se unen las dos partes óptimas exteriores por el puente óptimo en la losa corta.

## 3. Descenso por escalas de duración

Vamos a cubrir todas las posiciones de esos candidatos en $t$. Por (Cuerdas) en la duración total con $\gamma=3\alpha$ y la misma escala mínima, salvo costo rápido todo candidato de tolerancia $h$ tiene $|X(t)|\le C Q^{3\alpha} B^2$ y
$$
           |X(t')-X(t)|\le C Q^{3\alpha} w^{2/3}
                \qquad (s\le w\le T,\ |t'-t|\le w).
$$
Para cada escala $w$ que sigue, en $[t-w/2,t+w/2]$ usamos una malla determinista de celdas a tiempo $t$ de ancho $w^{2/3}$ en el rango anterior. En cada celda se consideran en los dos extremos del intervalo de tiempo los precios calculados desde el exterior, recortados a radio $C' Q^{3\alpha}w^{2/3}$ desde su centro en coordenadas $X$, con $C'$ suficientemente grande. Si un candidato pasa por la celda, al restringir su tramo a este problema sigue siendo candidato de tolerancia $h$. En efecto las partes exteriores se pueden reoptimizar y el máximo con el recorte es a lo sumo el total. Si un dato es vacío no hay tal candidato en el éxito del módulo.

Partimos de $w=T/2$, bajamos por razón $Q^{-r}$ y terminamos exactamente en $w_*=s Q^{3\eta}$, acortando el último paso si hace falta. El número de escalas está acotado por $2+3\nu/r$. En cada una de ellas se puede aplicar (Franjas) con $u=Q^r$ porque
$$
          C' Q^{3\alpha}\le u^{1/16},\qquad
   (1+h)/w^{1/3}\le C Q^{2\alpha-\eta}\le u^{-A}.
$$
Para $p$ prefijado, salvo probabilidad $C_p Q^{-p}$ en conjunto, en ninguna de las celdas de estas escalas hay $k$ candidatos separados en $t$ por $w^{2/3}/u$, tomando $k$ suficientemente grande según $p$ y los parámetros. En efecto hay a lo sumo $C Q^{3\alpha+2\nu}$ celdas por escala. Se eligen $k$ y el orden del primer error de (Franjas) para dominar esa unión, usando $A\ge20$. La aplicación se hace condicionalmente en el exterior de cada intervalo de tiempo por separado.

En la primera escala podría haber $O(Q^{3\alpha})$ celdas ocupadas. Para **iniciar** el descenso con un número fijo se aplica (Franjas) una vez en toda la losa de duración $T$ en el corte $t$, con los precios originales y el mismo $u,k$. Sus hipótesis se cumplen por $h$ y $D$. Así todas las posiciones se cubren por $k$ intervalos de radio $B^2/u$, por maximalidad de una colección separada. Estos intervalos tocan $\le C k$ celdas en la primera escala. En cada escala, por celda tocada, bastan después $k$ intervalos de radio $w^{2/3}/u$, que tocan a lo sumo $C k$ celdas en la siguiente dado que su ancho es al menos $w^{2/3}u^{-2/3}$. Por iteración quedan a lo sumo $K_0$ intervalos de longitud $\le 2 w_*^{2/3}=2 Q^{2\eta} b^2$ que cubren todas las posiciones en $t$, con $K_0$ independiente de $Q$ y $t$.

## 4. Copias independientes en los grupos

Por §2–3, con costo de fallo $\le C_p Q^{-p}$, la lista de **entradas** elegibles es no vacía y se cubre por $K_0$ intervalos como los anteriores. Esta última propiedad sólo usa $\mathcal E$. Ordenamos esas entradas y las dividimos por huecos mayores que $G=Q^{3\eta}b^2$. Quedan a lo sumo $K_0$ grupos, cada uno de diámetro $\le 2 K_0 G$ para $Q$ grande. En efecto los intervalos que cubren son más cortos que $G$ y en una misma componente los huecos son a lo sumo $G$.

En cada grupo usamos el intervalo entre sus extremos ampliado por $G/10$ a ambos lados en las dos caras de la losa corta, y todos los precios finitos de $f',g'$ en él. Así quedan incluidas las parejas elegibles del grupo porque $C_0 Q^\alpha b^2<G/10$. Se permite que entren parejas adicionales, pues toda concatenación es una candidata a la maximización original sin restricciones. Los máximos sin restricción interior de estos problemas tienen máximo $M$ cuando el ganador pasa por una pareja elegible. El fallo de esta última afirmación tiene costo **incondicional** rápido por §2.

En cada grupo tomamos la franja de su intervalo entre extremos ampliada en $G/3$ a cada lado, en coordenadas $X$. Son disjuntas. Construimos copias como en [franjas §1](franjas.md), conservando en cada una los relojes de su franja y completando con relojes nuevos. Condicionalmente en $\mathcal E$ las copias son independientes. En ambas muestras, la losa original y cada copia, los valores para todos los pares de su grupo son realizables dentro de la franja salvo un costo condicional rápido. En efecto la prueba de [cuerdas §2](cuerdas.md) en el intervalo inicial para duración $s$, con radio $Q^{4\eta}$ en unidades de $b^2$, $\gamma=\eta$ y $\omega=(1-\nu)/2$, da acceso y distancia a la cuerda $\le C Q^\eta b^2$ en todas las parejas. El margen $G/3-G/10$ basta. El número de grupos está acotado y los intervalos se especificaron antes de usar estos relojes.

Puesto que $|\theta| b=Q^{1-\nu}$ y $Q^{4\eta}\le (|\theta|b)^{1/8}$, en las copias se aplica (Fase) con la cota $K_0$. Su máximo tiene módulo de la media de fase $\le 1-d_0$ para cierta constante $d_0>0$. El costo condicional de que el ganador original no pase por una pareja elegible es $\le d_0/8$ salvo un conjunto de exteriores de costo rápido por Markov y §2. Para $Q$ grande los errores de las copias cuestan también $\le d_0/8$. Por tanto se obtiene (Renovacion) con $d=d_0/2$. No se usó independencia después de seleccionar los candidatos con los relojes de la losa corta.

