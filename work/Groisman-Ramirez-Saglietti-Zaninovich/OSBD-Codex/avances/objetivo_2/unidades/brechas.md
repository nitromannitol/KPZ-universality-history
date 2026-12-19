# Tres brechas de Airy en lugares arbitrariamente próximos

**14 de diciembre de 2026.** El objetivo de esta parte es obtener estimaciones relativas para discrepancias arbitrariamente raras. Seguimos la idea de emplear ventanas desiguales de [eje, 202–204](../../../eje/avances/204_ventanas_del_paisaje_y_ausencia_de_brazos.md), consulta del 14 de diciembre, (1) de la nota 204. Damos otra prueba del caso que se usará. No pasa por el problema de visitas en filas con $\ell\to\infty$. La tabla de contactos tiene el orden de [Dauvergne, lema 4.5 y figura 7](https://arxiv.org/pdf/2302.07802#page=35). Para nuestra suma es importante que los lugares distintos de la tabla puedan aproximarse entre sí sin ninguna separación mínima.

## 1. Estimación puntual

Sea $\mathcal A$ el conjunto parabólico de líneas de Airy de difusividad dos y
$G_i=\mathcal A_i-\mathcal A_{i+1}$. Para $t_1\le t_2\le t_3$ deterministas, $0<h<1/2$ y $L=\log(2/h)$,
$$
 \mathbb P\{\max(G_1(t_1),G_2(t_2),G_1(t_3))\le h\}
 \le \frac{C L^C h^9}{\sqrt{h^2+\min(1,t_3-t_1)}}.
 \tag{TresBrechas}
$$
En particular el precio en un lugar triple es de orden a lo sumo $h^8$ salvo logaritmos.

Pongamos $d_i=t_{i+1}-t_i$. Si ambos son $\le4$ tomamos un intervalo de longitud diez centrado en $t_2$. En el resto de los casos, si ambos son $>1$ tomamos intervalos de longitud uno centrados en los tres puntos. Si uno es $>4$ y el otro $\le1$, tomamos intervalos de longitud tres centrados en el punto aislado y el medio del par. Son disjuntos con distancia positiva cuando hay más de uno. Cada prueba dista $\ge1/2$ de los extremos de su intervalo.

Usamos [Dauvergne, teorema 3.8](https://arxiv.org/pdf/2302.00097#page=22) con tres líneas. Existe una ley auxiliar tal que dado el exterior de esos intervalos para las tres líneas, los interiores son puentes independientes, y al condicionar en el orden completo se obtiene la ley de Airy. La independencia se lee también del punto 2 de ese teorema sobre un solo intervalo grande, fijando después los tramos intermedios. El precio de descondicionar está acotado por una constante universal por el punto 3. Mantendremos en el numerador la condición de orden entre las tres líneas en cada intervalo.

En cada intervalo de centro $a$ sumamos a las líneas la misma función afín $a^2+2a(t-a)$. Pedimos valores corregidos de módulo $\le K=C L^C$ en las puntas y en los lugares de prueba. El descarte en la ley original es $\le C h^{12}$ por estacionariedad tras sumar $t^2$ y [los lemas 2.1–2.2](https://arxiv.org/pdf/2302.00097#page=10). Entre pruebas contiguas en el mismo intervalo pedimos además diferencias corregidas de módulo $\le K\sqrt{d_i}$, aumentando $K$ en esta condición. En efecto, una vez fijadas puntas buenas, la media del puente libre tiene pendiente $O(K)$ y sus incrementos tienen varianza a lo sumo $2d_i$. La misma cota de descarte vale tras descondicionar como arriba. Usamos $K$ para una cota común polilogarítmica en lo que sigue.

## 2. Precio del orden entre pruebas

Fijemos los valores en las puntas y en los lugares distintos de prueba, ordenados dentro de cada terna. En interiores separados quedan puentes libres independientes. En un tramo exterior, entre la punta y la prueba más cercana, de longitud $b\ge1/2$, el precio del orden es a lo sumo
$$
 C K^C u v (u+v)
$$
si $u,v$ son las dos brechas en la prueba. En efecto, para ternas decrecientes $x,y$ en la prueba y en la punta, reflexión en el primer choque y división por la densidad libre dan
$$
 F=\sum_{\pi\in S_3}\operatorname{sgn}(\pi)
 \exp\left(\frac{\sum_j x_j(y_{\pi(j)}-y_j)}{2b}\right).
$$
Cada exponencial es $\le1$ por reordenamiento. Tomando $x=(u+v,v,0)$ por traslación, las derivadas en el cuadrante hasta orden tres se acotan por $C K^C$. Vale $F(u,0)=F(0,v)=0$ y $\partial_{uv}F(0,0)=0$, pues el determinante $\det(\exp(x_i y_j/(2b)))$ tiene desarrollo alternante en $x$ de grado mínimo tres. Se integra la derivada mixta. En particular, con una prueba sola en el intervalo, los dos tramos exteriores juntos cuestan $\le C K^C h^2$. Cuando la prueba extrema tiene una vecina a distancia $d$, la otra brecha en esa extrema es $\le h+2K\sqrt d$ y el precio de ese tramo exterior es
$$
 C K^C h(h^2+d).
$$

En el tramo entre dos pruebas contiguas de tipos distintos a distancia $d$ el precio se acota por
$$
 C K^C\,\frac{h^2}{h^2+d}.
$$
Tomamos uno si $d=0$. Si $d>0$, dado el puente del medio, las probabilidades de orden de cada par son respectivamente decreciente y creciente en ese puente. El puente está asociado. En efecto sus evaluaciones sucesivas interiores en una malla finita son funciones crecientes de normales independientes por la transición del puente con coeficiente de regresión positivo. Se usa la desigualdad para productos y se pasa a mallas densas por continuidad, con probabilidad nula de mínimo exactamente cero para cada diferencia con extremos positivos. El precio común está entonces acotado por el producto de las dos probabilidades sin condicionar en ese puente. Por reflexión, para brechas $p,q$ en los extremos de un par, el factor es $1-\exp(-pq/(2d))$, ya que la diferencia tiene difusividad cuatro. En cada par el producto $pq$ es $\le h(h+2K\sqrt d)$. Esto da la cota, separando $d\le h^2$.

## 3. Integración

Para una terna de pruebas en un intervalo, los dos tramos exteriores y los dos interiores dan juntos $C K^C h^6$ como cota del precio de orden. Los factores $h^2+d_i$ se cancelan incluso a distancia cero. Para un par el resultado es $\le C K^C h^4$ pues queda un factor $h^2+d\le C$. Con un lugar aislado ya obtuvimos el exponente dos.

Falta pedir las pruebas $0\le G_i(t)\le h$ en la ley libre, usando el signo que ya impone el orden retenido. Una sola cuesta $C h$. Dos contiguas de distinto tipo cuestan $C h^2$ por independencia de la primera y tercera líneas dada la del medio. Para tres en un intervalo, pedimos primero las pruebas de la primera brecha en $t_1,t_3$. La densidad de la primera evaluación está acotada y, dado este valor, la varianza de la última es al menos $c(t_3-t_1)$ por la fórmula del puente y los márgenes. Se paga a lo sumo $C h^2/\sqrt{h^2+t_3-t_1}$, usando sólo una prueba a distancias $\le h^2$. Dadas las dos primeras líneas, la tercera cuesta $C h$ en $t_2$. Estas cotas son uniformes en las puntas. Multiplicando se obtiene (TresBrechas).

