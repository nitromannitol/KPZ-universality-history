# Incrementos en tiempo físico y al añadir filas

**13 de diciembre de 2026.** Damos un control simultáneo del cambio de una altura al mover una o las dos puntas. A distancias de tiempo físico menores que $\ell\log\ell$ se usa la inversión de [61] para evitar el costo aditivo de una franja entera de [168, (1)].

## 1. Enunciados

Conservamos los parámetros de [167, §1] y las convenciones de [168, §1]. Para $D$ se admite cualquiera de las tres leyes puras. En las visitas completas también se puede poner, en cada término por separado, una altura de OSBD sobre las mismas columnas, con los perfiles y perturbaciones de [167]. $m$ es el número de columnas utilizadas, incluidas ambas extremas en OSBD. Las unidades en los enunciados son crudas.

En una ventana polinómica, con probabilidad $1-O_A(\ell^{-A})$, valen simultáneamente las siguientes dos estimaciones. Las constantes pueden depender de las comparabilidades fijas.

* Sean $(u,v)$ y $(u',v')$ dos parejas de puntas en la misma banda de $m$ filas, con $V=v-u$, $V'=v'-u'$, $V/m=\theta\asymp\ell$, $V'/m\asymp\ell$, $H=\max(|u-u'|,|v-v'|)$. Entonces
$$
    |D_m(u',v')-D_m(u,v)-b_D(\theta)(V'-V)|
       \le C_A\left(\Lambda+\sqrt{H\Lambda}
                          +\frac{H^2}{m\ell^{3/2}}\right).
                                                                    \tag{1}
$$
* Se añaden $q\ge1$ filas consecutivas al final y se prolonga la duración en $q\lambda$, con $\lambda\asymp\ell$ y $m+q\le\ell^\nu$. Para $\theta=(v-u)/m\asymp\ell$,
$$
   |D_{m+q}(u,v+q\lambda)-D_m(u,v)-qg_D(\lambda)|
      \le C_A\sqrt\ell\left(
         \Lambda+\Lambda^{2/3}q^{1/3}+q(\lambda/\theta-1)^2\right).
                                                                    \tag{2}
$$
También se admite añadir las filas al principio y sustituir $u$ por $u-q\lambda$. La dirección del orden de las marcas se conserva.

Por [61, (1)] como en [167, §4], el paso de OSBD a las visitas con extremos nominales cerrados cuesta a lo sumo $C_A\Lambda$ simultáneamente. Para las leyes puras siempre podemos usar también el evento correspondiente a la inversión de filas y tiempos. Para Poisson el tiempo cambia de signo y se invierte el orden de las marcas, conservando ambos extremos cerrados. Para el browniano de dos lados se usa la familia invertida y reflejada $t\mapsto-B(-t)$, que conserva los incrementos al orientar de nuevo el intervalo. Se trabajará con estos eventos desde el comienzo.

## 2. Una prolongación corta

Sea $0\le h\le\ell\Lambda$ y supongamos que las duraciones de $(u,v)$ y $(u,v+h)$ por fila son comparables con $\ell$. Afirmamos que
$$
      |D_m(u,v+h)-D_m(u,v)-h|
                          \le C_A(\Lambda+\sqrt{h\Lambda}).        \tag{3}
$$
La cota inferior se obtiene prolongando en la última fila. Para una cuenta en $(v,v+h]$ o para el correspondiente incremento browniano con deriva, la desviación respecto de $h$ es $O_A(\Lambda+\sqrt{h\Lambda})$ simultáneamente por Chernoff o la cola gaussiana en tiempos enteros y redondeo interior y exterior. En el caso browniano se pagan las oscilaciones de longitud hasta dos por reflexión.

Para la superior cortamos un óptimo de la caja más larga en el tiempo $v$. Sea $p$ la última fila en que se tomaron marcas hasta $v$ incluido, con $p=0$ si no se tomaron. En la versión browniana se usa una fila cuyo intervalo contiene $v$. El peso del prefijo es a lo sumo $D_m(u,v)+C_A\Lambda$. Para las visitas, el prefijo cubre las primeras $p$ filas y se aplica [61, (1)] en tiempo y filas invertidos, con el prefijo vacío incluido en el máximo. Para los libres no cuesta nada completar filas con incrementos nulos.

Si $0<p<m$, en Poisson fijamos el corte tras $p$ en el máximo de $v$ y la última marca tomada en la fila $p$ en toda la cadena. Las marcas posteriores de otras filas son posteriores a ese corte. Se pueden elegir todos los cortes siguientes en $[v,v+h]$, moviendo los de filas vacías en el libre. La parte de la fila $p$ que queda después de $v$ se cuenta aparte en el sufijo. Si $p=0$ sólo es necesario que las $m-1$ últimas filas dispongan de tiempo $\le h$, lo que se logra moviendo el primer corte hasta al menos $v$. Para el browniano las filas posteriores a $p$ ya están en ese intervalo. En todos los casos quedan tras $v$ a lo sumo $C_A\Lambda$ filas disponibles para el peso restante, incluyendo la posible fila de cruce. En efecto, si $L$ filas consecutivas entre cortes tienen duración $\le\ell\Lambda$, por [168, (4)] en la trayectoria óptima
$$
                 c L\le\Lambda+C_A(\Lambda^{1/3}L^{2/3}+\Lambda)
$$
y entonces $L=O_A(\Lambda)$. Esto se aplica a $L=m-p$ si $p>0$ y a $m-1$ si $p=0$, omitiendo alturas nulas.

El sufijo está dominado por el libre de $r=\lceil C'_A\Lambda\rceil$ filas terminando en la última, a las mismas puntas $v,v+h$, agregando si hace falta filas anteriores de tiempo cero. Para Poisson ese libre es
$$
                   \le h+C''_A(\Lambda+\sqrt{h\Lambda}) .
$$
En tiempos enteros a distancia $h\ge r$ se usa [113, (1)] a nivel $C_{A'}\Lambda^{2/3}$ y unión polinómica, ya que $2\sqrt{rh}+\Lambda^{2/3}\sqrt h\,r^{-1/6}=O_A(\sqrt{h\Lambda})$. Para duraciones menores se amplía hasta $r$, redondeando al exterior. El browniano admite la misma cota para toda duración por el argumento de tiempos enteros de [168, (3)] con $r\asymp\Lambda$. Se conserva aquí el error de redondeo $O_A(1+\sqrt r+\sqrt\Lambda+\Lambda^{2/3}r^{-1/6})$ antes de mayorarlo como en esa fórmula. Los eventos para las bandas de $r$ filas se piden después de fijar la constante para el control de $L$, sin condicionar en dicho control. Esto prueba (3). Como $|b_D(\theta)-1|\le C/\sqrt\ell$ por [57, (2)] y la fórmula de $a$, se puede centrar en (3) con cualquier $b_D(\theta)h$ de pendiente comparable.

## 3. Escalas mayores

Primero variamos el extremo derecho entre $v_1$ y $v_2$ con $h=|v_2-v_1|>\ell\Lambda$. Denotemos por $\theta_i$ las pendientes efectivas correspondientes. Para cada $i=1,2$ probaremos una cota superior para
$$
    D_m(u,v_i)-D_m(u,v_j)-b_D(\theta_i)(v_i-v_j),
                              \qquad j=3-i ,
$$
con el lado derecho de (1) en $H=h$. Sea
$$
                r=\left\lceil C_0(h/\ell)^{3/2}\Lambda^{-1/2}
                                                   \right\rceil
$$
con $C_0$ grande. Si $r\ge m$, por [167, (1)] y [64, (2)] con $H$ de esa fórmula mayor que $\nu+1$, el error es a lo sumo
$$
             C_A\left(s_m(\theta_i)\Lambda^{2/3}
                                 +h^2/(m\ell^{3/2})\right),
$$
suficiente porque $s_r(\theta_i)\Lambda^{2/3}=O_A(\sqrt{h\Lambda})$. El sumando cuadrático es la pérdida entre la tangente en $\theta_i$ y la forma en $\theta_j$. Para $a$ la identidad es exacta.

Si $r<m$, sea $p$ el tiempo antes de las últimas $r$ filas en un óptimo hacia $v_i$. Por [168, (4)]
$$
                  |v_i-p-r\theta_i|
                          \le C_A\ell\Lambda^{1/3} r^{2/3}.
$$
También $h\le C_0^{-2/3}\ell\Lambda^{1/3}r^{2/3}$. Las dos duraciones desde $p$ hasta $v_i,v_j$ son comparables con $r\ell$ eligiendo $C_0$ suficientemente grande, pues $r\ge C_0\Lambda$. Se conserva el prefijo, se estima la última banda hacia $v_i$ por arriba y hacia $v_j$ por abajo mediante [168, (1)–(2)] con tangente en $\theta_i$. El costo de la pérdida cuadrática es a lo sumo $C_A s_r(\theta_i)\Lambda^{2/3}$ igual que los errores. Esto da la cota requerida. Se fijan de antemano comparabilidades algo más amplias en [168] y se escoge después $C_0$.

Las pendientes de apoyo de dos cajas de la misma altura con $|\theta_i-\theta_j|\le 2H/m$ difieren, por [64, (1)] con exponente de precisión $\nu+2$, a lo sumo en
$$
                   C H/(m\ell^{3/2})+C\ell^{-\nu-3/2}.
$$
Al multiplicar por $H$ se absorbe el segundo término en el error de (1) por la desigualdad del producto. Esto vale también para $a$ y permite aplicar las dos cotas con un mismo apoyo. Así queda probado el caso de una sola punta, por (3) y la inversión.

**Dos puntas.** Fijemos $c>0$ con $V,V'\ge c m\ell$. Si $H\le c m\ell/2$ se cambia una punta a la vez, con pendientes efectivas aún comparables y el cambio de apoyo ya estimado. Si $H>c m\ell/2$ y $m\ge\Lambda$, basta usar [167, (1)] en las dos cajas y el costo de la tangente de [64, (2)]. En efecto $\sqrt\ell\,m^{1/3}\Lambda^{2/3}\le m\sqrt\ell\le C H^2/(m\ell^{3/2})$.

Para $H>c m\ell/2$ y $m<\Lambda$, el argumento del libre en §2 ampliando el número de filas hasta $\lceil\Lambda\rceil$ da
$$
                       |D_m(u,v)-V|\le C_A(\Lambda+\sqrt{V\Lambda})
$$
para la parte superior, y lo mismo con las otras puntas. Para el signo inferior basta la primera fila en los libres. En las visitas se resta además $C_A m^2\Lambda$ por [44, (4a)], costo $o(\sqrt{V\Lambda})$ en este rango. Entonces las dos raíces cuadradas son $O(\sqrt{H\Lambda})$ y $|b_D(\theta)-1||V'-V|\le C H/\sqrt\ell\le C'H^2/(m\ell^{3/2})$. Con esto queda probado (1).

## 4. El cambio de filas

Comenzamos con $\lambda=\theta$. La cota inferior de (2) resulta de concatenar en $v$ y usar [167, (1)] en las $q$ últimas filas. Si $q\ge m$ o $m\le C_1\Lambda$ con $q<m$, el signo superior resulta de [167, (1)] en las dos alturas. Para $q<m$ y $m>C_1\Lambda$, cortamos un óptimo de la banda larga entre las dos bandas en tiempo $v'$ con
$$
              H_0=|v'-v|\le C_A\ell(\Lambda+\Lambda^{1/3}q^{2/3})
$$
por [168, (4)]. Eligiendo $C_1$ suficientemente grande, la primera duración por fila sigue siendo comparable con $\ell$. Usamos (1) para estimar el valor de las $m$ primeras filas hasta $v'$ y [168, (1)] para las últimas $q$ desde allí. Los términos lineales con $b_D(\theta)$ se cancelan. El error cumple
$$
    \sqrt{H_0\Lambda}+\frac{H_0^2}{m\ell^{3/2}}
                  \le C'_A\sqrt\ell\,(\Lambda+\Lambda^{2/3}q^{1/3})
$$
pues $m\ge\max(q,\Lambda)$. Queda demostrado (2) en la pendiente de partida.

Para cambiar $\theta$ por $\lambda$ aplicamos (1) en la banda larga a distancia $q|\lambda-\theta|$, con apoyo en $\theta$. Escribiendo $e=|\lambda/\theta-1|$, el término lineal cambia el centro agregado a $q(g_D(\theta)+b_D(\theta)(\lambda-\theta))$, distinto de $q g_D(\lambda)$ en $O(\sqrt\ell(1+qe^2))$ por [64, (2)] con precisión $\nu+2$. La parte cuadrática del error en (1) es $O(\sqrt\ell\,qe^2)$ y se usa además
$$
      (\Lambda q e)^{1/2}
        =(\Lambda^{2/3}q^{1/3})^{3/4}(qe^2)^{1/4}
        \le\Lambda^{2/3}q^{1/3}+qe^2 .
$$
Esto prueba (2), incluida la otra punta por inversión.
