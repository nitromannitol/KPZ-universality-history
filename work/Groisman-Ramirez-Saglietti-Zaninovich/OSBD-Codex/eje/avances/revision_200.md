# Revisión independiente de [200] · Varias brechas en un mismo puente

**14 de diciembre de 2026. Dictamen favorable.** Revisé [200, §§1–3](200_varias_brechas_en_un_mismo_puente.md), versión con SHA-256 `6150c90d66d0f35265de64b5105bfbeef0bc89ffefa1dd54eebda2fc62c3c273`, contra [198, §§1–5](198_repulsion_condicional_en_puentes_de_muchas_lineas.md) y [199, §§1–5](199_paquetes_seleccionados_en_las_primeras_lineas.md). No encontré una brecha matemática. Se conserva el producto de umbrales de (1), incluso cuando los índices ensayados están separados y el bloque elegido contiene brechas adicionales. La iteración preserva el factor $\Pr(\mathcal F)$ en el término principal.

## 1. Factores retirados y grados

Denoto por $Q(D)$ los pares $p<q$ dentro del bloque con $\{p,\ldots,q-1\}\subseteq D$. La inclusión admite igualdad, necesaria incluso para un solo índice. Para evitar ambigüedad editorial conviene usar $\subseteq$ en (1). Al trabajar en un bloque de $j$ líneas se recorre todo el bloque, como aclara [200, §2]. El límite fijo se aplica al número de brechas ensayadas.

Si las componentes consecutivas de $D$ tienen tamaños $m_1,\ldots,m_a$ en índices de brechas, entonces
$$
 |Q(D)|=\sum_\nu\binom{m_\nu+1}2,\qquad
 d(D):=|D|+2|Q(D)|=\sum_\nu m_\nu(m_\nu+2)\le k(k+2)
$$
para $|D|\le k$. Este es el grado de homogeneidad del producto, uniforme en $j\le L^3$. Para $k$ partículas con todas sus brechas ensayadas, $m_1=k-1$, dando $k^2-1$. Con dos brechas consecutivas y argumentos $0<a\le b\le1$ el producto es $a^3 b^5$.

Si se retiran índices cuyos argumentos truncados son $\ge L^{-c}$, todo par perdido contiene uno de esos índices. Su máximo es por tanto $\ge L^{-c}$. El producto reducido se acota por $L^{c d(D)}$ veces el original. Esto valida ambos descartes. En [200, §2] se usa $b_*/\sqrt U\ge L^{-B-6}/2$ y en §3 se usa $D_\rho/(\rho S)=L^{-20}$. También se cubre el caso en que no quede ningún índice.

## 2. Varios desplazamientos en un bloque fijo

Tomo los parámetros de [198] con $B=A'+10$, donde $A'$ es el exponente de control de las puntas en ese bloque. Después del primer descarte, $1\le l_i\le b_*$ para $i\in D$. Pongo $g_i=z_i-z_{i+1}$ y $\delta_a=\sum_{i\in D,\ i\ge a} b_i$, con $b_i\in[b_*,2b_*]$ enteros. El cambio $z'=z+\delta$ conserva el orden estricto y produce exactamente $g'_i=g_i+b_i$ en $D$, dejando las demás brechas iguales. Como $\|\delta\|_\infty\le 2k b_*$, en la ventana central de [198, §5] ambas mitades tienen incrementos admisibles aun tras el cambio. En efecto las diferencias relevantes son $\mu U+O_k(L^B\sqrt U)$ y $\log U\ge L^{12}$.

Sea $p(z)$ la masa central bajo los puentes independientes sin restricciones. El cociente de dos masas binomiales sucesivas tiene logaritmo $O_k(L^6/\sqrt U)$ en la ventana ampliada en $2k b_*$. El número de pasos es $\le2kjb_*$, luego $p(z)\le C_k p(z')$ uniformemente en $j$. Para la parte de orden, [198, (5)] da directamente, con $w=\delta/\sqrt{\mu U}$,
$$
 \frac{R_0(\alpha,\beta)}{R_0(\alpha+w,\beta)}
   \le \exp(2\|\beta\|_\infty\|w\|_1)
                    \frac{\Delta(\alpha)}{\Delta(\alpha+w)} .
$$
La integral positiva y la normalización exponencial aportan cada una a lo sumo un factor $\exp(\|\beta\|_\infty\|w\|_1)$. El exponente total es $O_k(L^{-3})$ por $j\le L^3$ y la elección de $b_*$. En la otra mitad se usa la transposición del determinante.

Para cada par en $Q(D)$ vale incluso
$$
 \frac{z_p-z_q}{z'_p-z'_q}
   =\frac{\sum_{i=p}^{q-1}g_i}{\sum_{i=p}^{q-1}(g_i+b_i)}
   \le \frac{\max_{p\le i<q}l_i}{b_*}.
$$
Los otros cocientes son $\le1$. El producto de las dos mitades aporta los cuadrados. En detalle, si $T(z)=R(x,z)R(z,y)$, por [198, (4)] y las cotas de arriba,
$$
   T(z)\le C_k\prod_{(p,q)\in Q(D)}
          \left(\frac{\max_{p\le i<q}l_i}{b_*}\right)^2 T(z')
               +C_k e^{-L^{11}} .
$$
Los errores absolutos se controlan usando que cada $R$ está entre cero y uno y cada $R_0$ utilizado difiere de su $R$ en $\le e^{-L^{11}}$. El error absoluto de [198, (4)] se mantiene aditivo, sin dividirlo por un determinante potencialmente pequeño.

La masa con orden y sin barreras es $p(z)T(z)$ por desintegración en el centro. Se multiplica la desigualdad por $p(z)$, se promedia sobre los $(b_*+1)^{|D|}$ desplazamientos y se suma. Para cada $z'$ y cada elección de $1\le g_i\le\lfloor l_i\rfloor$ se recuperan $b_i=g'_i-g_i$ y después todo $z$. Resultan los factores adicionales $\prod_{i\in D}(l_i/b_*)$ por la multiplicidad máxima. La suma en las imágenes se acota por $\sum_{z'}p(z')T(z')=P_o$, la aceptación del orden solo. Las imágenes no necesitan respetar las barreras, que ya se descartaron en el numerador. El error absoluto se promedia con $\sum_z p(z)\le1$.

Por [198, §4] y la extensión con techo de [199, §1], la aceptación con barreras es al menos $P_o/2$ y al menos $e^{-L^8}$ para $L$ grande. El factor $P_o$ se cancela en el término principal. La ventana central descartada y los errores absolutos cuestan tras dividir a lo sumo
$$
             C_k e^{L^8}(j e^{-cL^{12}}+e^{-L^{11}})
                                  \le e^{-L^9}.
$$
Se reemplaza $b_*$ por $\sqrt U$ con costo $\le (2L^{B+6})^{d(D)}$ y se restituyen los factores retirados. Esto prueba [200, (3)].

## 3. Elección del bloque y reaparición del evento de regularidad

Se fija una ventana determinista de la lista de [199], con los parámetros de esa nota. Después de retirar $l_i\ge D_\rho$, sea $E$ un conjunto no vacío de índices pendientes. En $\mathcal R$ y el acierto de sus pruebas se toma la componente de brechas $<D_\rho$ que contiene a $\min E$. Por [199, §4] el número de partículas que abarca es menor que $\lfloor J/3\rfloor$, pues de lo contrario habría esa cantidad en longitud $\le J D_\rho\le J L^{-20}S$. Como $k\le J/2$ eventualmente, existe la vecina inferior dentro de las primeras $J$ líneas.

Para el bloque así obtenido se tienen los controles siguientes.

* La distancia de cada línea a su recta de pendiente $\mu$ por el centro es $\le2 L^{C_1}\sqrt U$ por [199, (2)]. Aquí $S e^{-2PL}/\sqrt U\le L^{C_0}e^{-PL}$. Cada cuerda de borde está separada de la vecina correspondiente en al menos $D_\rho-4L^{C_1}\sqrt U\ge L^6\sqrt U$ porque $D_\rho/\sqrt U=L^{C_1+20}$.
* El ancho en cada punta es $\le JD_\rho+4L^{C_1}\sqrt U$ y la desviación del incremento en la ventana es $\le4L^{C_1}\sqrt U$. Las brechas de punta son $\ge S e^{-5PL}\ge\sqrt U e^{-5PL}$. Por tanto sirven $A'=C_0+10$, $P'=5P$ en [198]. Además $\log U\ge(2/3)L^{14}-2PL-2C_0\log L\ge L^{12}$.

Una vez fijados los índices del bloque se conservan sólo las condiciones sobre puntas y barreras, medibles en el exterior del bloque. El argumento que las dedujo sí miró el interior. Por eso se suprimen tanto $\mathcal R$ como la regla de selección antes de condicionar. Para un bloque candidato $B_0=[a,b]$ de índices de partículas se tiene $D=E\cap\{a,\ldots,b-1\}$, con $\min E\in D$ y $a-1,b\notin E$. Esas últimas condiciones son combinatorias. Las brechas de $E\setminus D$ usan sólo líneas exteriores al bloque, aunque se observen en el centro de la ventana temporal. Tampoco hay pares de $Q(E)$ que crucen un borde del bloque. Por eso $\mathcal P_E=\mathcal P_D\mathcal P_{E\setminus D}$ exactamente.

Escribamos $t_i=\min(1,l_i/(\rho S))$ y
$$
     p_E=\Pr\left(\mathcal F\cap\bigcap_{i\in E}\{G_i(v)\le l_i\}\right).
$$
El evento de las pruebas restantes junto con $\mathcal F$ es exterior para el bloque fijo. Dado ese exterior, la ley de las líneas interiores del bloque es la de [199, §2]. En efecto, con los extremos fijados cada camino legal de formas tiene el mismo factor de densidad por la biyección RSK, pues el número de tableaux de inserción sólo depende de la forma terminal. Se aplica [198] con las vecinas fijadas como barreras. Por [200, (3)] se controla el costo de $D$, usando $\min(1,l_i/\sqrt U)\le L^{C_0}t_i$. Al integrar se pueden retirar las condiciones exteriores adicionales y se obtiene
$$
 p_E\le \Pr(\mathcal R^c)+
     \sum_{B_0}\left(L^C\mathcal P_D(t)+e^{-L^9}\right)p_{E\setminus D}.
$$
La suma tiene a lo sumo $J^2$ términos. Cada $p_{E\setminus D}$ es una probabilidad bajo la ley original, lo que autoriza volver a imponer $\mathcal R$ en el paso siguiente. No queda un condicionamiento en las líneas remuestreadas previamente.

Comprobé el margen que requiere esta recurrencia. En [199, §3] el fallo del módulo se pide $\le C e^{-2PL}$ ajustando la constante de las pruebas diádicas. Para §4, después de la unión en $O(e^{PL})$ tiempos, las tres cotas de fallo son a lo sumo
$$
 C e^{PL-cL^6},\qquad C L^8 e^{-4PL},\qquad
 C e^{PL}(1+L^{21})(C L^{-15})^{\lfloor J/3\rfloor}.
$$
Se usó $y=L^4$, $J=\lfloor L^3\rfloor$. De ahí $\Pr(\mathcal R^c)\le C e^{-2PL}$ para la construcción de esa nota. Se necesita este margen más allá del enunciado de [199, §1]. En cada rama se eliminan índices y hay a lo sumo $k$ pasos. La suma de errores está acotada por $L^{C'}(e^{-2PL}+e^{-L^9})\le C e^{-PL}$, pues todos los argumentos se truncan al uno. Los términos principales acaban en $p_\varnothing=\Pr(\mathcal F)$ y reúnen exactamente el producto completo. Al reincorporar los índices de umbral grande sólo se pierde una potencia fija de $L$ en ese término. Así queda (2).

La cota es para el evento exterior del **proceso de forma** en una ventana prefijada. El error aditivo queda fuera del factor $\Pr(\mathcal F)$, lo que importa para eventos exteriores raros.

## 4. Controles finitos

Como contraste independiente, por enumeración en memoria confirmé la partición de los pares $Q(E)$ y la exterioridad de las brechas restantes en 16 398 elecciones de conjunto y bloque con hasta once partículas. Para dos a cinco partículas ensayé brechas sin prueba de valores entre uno y tres, umbrales ensayados uno o dos, $b_*=2$ y desplazamientos enteros de dos a cuatro. En 22 500 cambios de vector verifiqué los cocientes de cada par conectado y la cota de multiplicidad agrupando por vector imagen a umbrales fijos. Son controles finitos de las identidades, independientes de las estimaciones probabilísticas.
