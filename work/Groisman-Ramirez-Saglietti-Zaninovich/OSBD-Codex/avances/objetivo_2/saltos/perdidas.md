# Del acercamiento al intercambio con pérdida pequeña

## 1. Pérdidas pequeñas con precios en una ventana creciente

Usamos las unidades de [separación](repulsion.md) y la misma ley de los relojes. Sea $0<a<1/20$, $0<r<1/2$, $T\ge r^{-600}$. En una consulta con las dos listas y los precios aditivos de esa nota, consideramos los candidatos cuya pérdida en unidades de $B=\sigma T^{1/3}$ es a lo sumo $r^{120}$. Salvo probabilidad $\le C r^4$, hay acceso, y el diámetro en norma uniforme de todos los candidatos es a lo sumo $r^2 R/4$ en filas. Las mismas cotas sirven para cualquier número fijo de consultas simultáneas.

Se restan los dos máximos de las respectivas listas. Como en [cuatro consultas §2](cortes.md), por (PisoCaja) con $D=C r^{-a}$ y (Trayecto) con $V\le r^{-a}$, salvo costo $C_p r^p$ para cada $p$ fijo, los candidatos tienen posiciones transversales en radio $C r^{-2a} R$ y módulo en unidades de $R$ a lo sumo
$$
                       C r^{-2a}(|u-v|+1/T)^{1/3},
                                  \qquad u,v\in[0,1]
$$
en tiempo normalizado. Para el piso se usa el par de máximos de ambas listas. La cota es simultánea con las dos posiciones laterales en una marca.

Se divide $[0,T]$ en $\lceil r^{-9}\rceil$ intervalos de duración $w$ común. Si el diámetro supera el umbral hay un intervalo en que los dos candidatos se separan por más de $r^2 R/5$ en todo el tramo y cada uno oscila transversalmente menos de $r^2 R/100$, por $r^{3-2a}=o(r^2)$. Elegimos en la primera punta y la última de ese tramo sendas celdas de longitud $\tau w^{2/3}$ para el candidato inferior. Hay $\le C r^{-22}$ opciones de tramo y par de celdas, pues $w/T\asymp r^9$ y $9+12+4a<22$. Para una opción conservada el desplazamiento transversal entre centros es $\le r^2 R/50$. En ese tramo tomamos la franja en torno a la recta entre centros de radio $r^2 R/20$. El candidato inferior se queda en la franja y el otro la evita.


Como en [empates §2](../empates.md), revelamos los relojes exteriores a la franja y llamamos $Z$ al mejor valor global que evita la franja en el tramo. Si hay testigos este valor es finito. El mejor valor global con el paso por las dos celdas dentro de la franja tiene que estar en $[Z-r^{120}B,Z+r^{120}B]$, por optimalidad aproximada de los dos testigos. Completamos los relojes del tramo fuera de la franja por otros independientes. Este campo es independiente de lo revelado. En él, para los precios de puente entre las dos celdas se puede exigir permanencia en la franja sin cambio, salvo probabilidad $C_p r^p$ para cada $p$. En efecto se aplica (Tubo) de [anticoncentración](../anticoncentracion.md) a las parejas extremas a dirección entre centros, con margen de radio $r^2 R/40$. La dirección cambia en $O(r^{-7}T^{-1/3})$, y la razón entre el radio y $w^{2/3}$ es de orden $r^{-4}$, que se admite por $T\ge r^{-600}$. Se encierran los óptimos intermedios por orden. En el éxito el valor dentro de la franja coincide con el máximo en el campo completado entre las dos celdas, con los precios de prefijo y sufijo ya conocidos.

Se aplica (Intervalo) de [anticoncentración §§1 y 8](../anticoncentracion.md) en esa dirección a la consulta completada, sumando el cambio de centrado en los precios y omitiendo parejas con alguno de ellos no finito. Si no hay ninguna pareja se descarta la opción. La cota condicional, sin imponer el éxito del tubo, es
$$
                  C\left(\frac{1+2r^{120} B}{w^{1/3}}\right)^{1/2}
                                   \le C r^{117/2}.
$$
Tras la unión y los fallos de módulo y tubo esto da lo anunciado.


## 2. El ensayo de intercambio sin acoplar toda la losa

Sea $0<\epsilon<1$. En el suceso $E$ de [intercambio §1](intercambio.md), reemplacemos el umbral de pérdida por $r^{120}$, y la restricción (Resolucion) por
$$
                  T\ge r^{-600},\quad A=r^{-a_1}.
$$
Aquí $0<r<1/2$ es real y no tiene restricción diádica. En particular las entradas y los destinos están en radio $A$ y la separación de los destinos es al menos $1/A$ en las unidades de $R$. Para $a_1>0$ suficientemente pequeño,
$$
                         \mathbb P(E)\le C_\epsilon r^{2-\epsilon}.
 \tag{IntercambioPotencia}
$$
En efecto tomamos $a$ de (Repulsion) con ese $\epsilon$ y $a_1<\min(a/10,1/20)$. Por los prefijos comunes y el orden invertido de los dos interiores en el corte medio, éstos se encuentran en $s_* T$ con $s_*\ge1/2$. Por el módulo de §1, $r^{a_1}\le C r^{-2a_1}(1-s_*+1/T)^{1/3}$. Luego $1-s_*\ge c_0 r^{9a_1}\ge r^a$ para $r$ pequeño. Se puede tomar el encuentro entre marcas como en [intercambio §3](intercambio.md).

Al intercambiar sus continuaciones se producen dos candidatos para los exteriores de pérdida individual $\le r^{120}$, pues se conserva la suma y ninguna pérdida es negativa. Por el diámetro de §1 los dos exteriores originales tienen distancia $\le r^2 R/2$ en ese punto. Son disjuntos por hipótesis. Se aplica (Repulsion) con la consulta derecha $f$ hacia el mayor destino. El otro camino es óptimo entre sus puntas y queda estrictamente a la izquierda. Esto da (IntercambioPotencia), sumando los fallos de §1. Todos los órdenes de momento se fijan una vez elegido $a_1$.

