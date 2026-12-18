# Convergencia de la lista completa de brechas

## 1. El resultado en OSBD

Tomemos las hipótesis y cualquiera de las dos leyes condicionadas de [Euler visible §3](euler.md) y el acoplamiento (SoporteVisible). Una vez normalizada la ventana a longitud uno, escribimos $V^n$ para las longitudes de las brechas **entre** los puntos de discrepancia de $K_n$, ordenadas de mayor a menor y completadas con ceros. Análogamente $\widehat V^n$ usa los tiempos de $L_n$. Cuando haya menos de dos puntos se toman todos los términos cero. Sea $V$ la lista de [intervalos](intervalos.md) para el mismo $K$ de ese acoplamiento. Entonces para todo $p>1/2$ y algún $e_p>0$,
$$
     \mathbb E\sum_{i\ge1}
                \left(|V_i^n-V_i|^p+|\widehat V_i^n-V_i|^p\right)
                              \le C_{A,p}\Lambda_n^{-e_p}.
 \tag{BrechasInteriores}
$$
Se usa $0<l\le A$, con uniformidad local en la pendiente. En particular, si $n\to\infty$ y $\delta\sqrt n\to0$, las dos listas tienden a una misma lista $Y\mathcal V$ en ley en $\ell^p$ para todo $p>1/2$. Para $p<1$ se usa la distancia suma de las potencias de orden $p$. Se tiene
$$
   \mathcal V\sim\operatorname{PD}(1/2,1/2),\qquad
   (X,Y,Z)\sim\operatorname{Dirichlet}(1/2,1/2,1/2),
 \tag{IntervalosOSBD}
$$
con independencia entre $\mathcal V$ y el triple. El límite es conjunto con las esperas de ambos extremos y la masa total de [extremos](extremos.md), que a través de (Diversidad) determina el coeficiente del número de brechas grandes de la lista límite al bajar el umbral. Se puede dividir cada lista por su propio lapso para obtener directamente $\mathcal V$ en el límite, con una convención arbitraria a lapso cero, pues $Y>0$ casi seguramente.

## 2. Una cota de conteo en todos los tamaños

Para cada lista $v$ en §1 normalizada por la longitud de la ventana completa, incluidos los dos condicionamientos y el límite continuo a $l=0$, se cumple
$$
            \mathbb E\#\{i:v_i>u\}\le C_A u^{-1/2}
                                 \qquad(0<u\le1).
 \tag{CuentaBrechas}
$$
En efecto esas brechas tienen puntas izquierdas separadas entre sí por más de $u$. Partimos $[0,1]$ en $\lceil 2/u\rceil$ celdas de longitud igual, y sumamos las probabilidades de presencia de algún punto en cada celda. Para el espacio discreto, con $k$ filas en una celda se paga a lo sumo $C_A\delta\sqrt k/l\le C_A'\sqrt{k/n}$ por (Corto) en la ley original, pues el costo de cualquiera de los dos condicionamientos es dividir por una probabilidad $\ge c_A l$ para $n$ grande. Se suma por Cauchy–Schwarz usando que el total de filas es $n$. Para el tiempo discreto en las marcas de OSBD, una celda de duración física $b$ tiene costo $\le C_A\delta\sqrt b/l$ por el cono de [espera §3](../saltos/espera.md) y traslación. La suma es del mismo orden.

En el continuo con $l>0$ se usa antes del condicionamiento que la probabilidad de presencia en una celda de largo $d$ es a lo sumo $C_A l\sqrt d$ por (Cola) de [horizonte](../paisaje/horizonte.md). El soporte no contiene los extremos deterministas casi seguramente por la misma cota en intervalos decrecientes. El caso $l=0$ se obtiene también del cambio de ley de §4.

## 3. De cercanía de cerrados a cercanía de longitudes

Sean dos cerrados no vacíos en $[0,1]$ a distancia de Hausdorff $\le h$. Sus listas de longitudes internas $v,w$ satisfacen $\sup_i|v_i-w_i|\le2h$. En efecto para una componente interna $(a,b)$ de longitud $>2h$ del primer complemento, $(a+h,b-h)$ no contiene punto del segundo cerrado. Queda dentro de una componente interna de éste porque hay puntos correspondientes a $a,b$ dentro de distancia $h$. Dos componentes distintas que superan el umbral dan componentes distintas, al quedar un punto del segundo cerrado entre las dos versiones recortadas. Esto acota el término de cada rango en un sentido y se invierten los papeles. La reflexión de un cerrado preserva su lista.

Por (SoporteVisible), con $h=C\Lambda_n^{-e}$, en el éxito se tiene esta cota para las dos listas discretas frente a $V$. Por (CuentaBrechas), para cada lista $v$,
$$
        \mathbb E\sum_i v_i^p\mathbf1_{\{v_i\le h\}}
                        \le C_{p,A}h^{p-1/2}
$$
sumando las capas diádicas bajo $h$. En el éxito y en los rangos donde alguna longitud supera $h$, multiplicamos el número de esos rangos por $(2h)^p$ y obtenemos el mismo orden en esperanza. En el fallo, de probabilidad $\le h$ ajustando constantes, basta usar la suma de longitudes $\le1$ en cada lista para acotar la suma de potencias de las longitudes mayores que $h$ por $\max(1,h^{p-1})$. Esto demuestra (BrechasInteriores).

## 4. Deriva que tiende a cero

La ley conjunta de $K$ y la función $D_P$ en $[0,1]$ para $0<l\le1$ difiere en variación total de la de deriva cero en a lo sumo $C l$. Usamos la representación de [extremos §3](extremos.md) teniendo ahora como variable canónica el movimiento $W$ ya con la deriva incorporada. Respecto de la ley a cero del par movimiento y umbral $q$, se multiplica por
$$
        \frac{c_0(1)}{c_l(1)}
                 \exp\{l W(1)-l^2/2-2l q\}.
$$
Se usa Cameron–Martin en el intervalo unitario. El cambio de la constante es $O(l)$ por [reflejado §1](reflejado.md) y la diferencia con uno se integra a costo $O(l)$ por $0\le q\le\sup W$ y los momentos exponenciales del supremo en módulo del browniano. Así vale la afirmación por imagen medible. En particular (CuentaBrechas) se conserva al llegar a cero, por truncación de la cuenta o usando que es $\le 1/u$. Las convergencias de §1 se siguen de (BrechasInteriores), (SoporteVisible), esta estimación y (ParticionInterior) de [intervalos](intervalos.md). No se afirma convergencia en variación total de las listas discretas al continuo.

El corte $p>1/2$ es necesario para que la lista límite pertenezca a $\ell^p$, por (Diversidad) y $M>0$. Esto también revela la escala crítica para sumar las raíces de las brechas.
