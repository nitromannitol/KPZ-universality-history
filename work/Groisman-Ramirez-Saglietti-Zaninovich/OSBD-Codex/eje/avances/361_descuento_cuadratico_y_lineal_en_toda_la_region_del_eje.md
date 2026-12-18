# Descuento cuadrático y lineal en toda la región del eje

**15 de diciembre de 2026. Objetivo B.** Obtenida la curvatura, podemos elegir la pendiente del comparador según la distancia entre las cajas. El descuento es cuadrático hasta distancias de orden de la duración en filas. A partir de ellas se conserva un descuento lineal con coeficiente creciente en las unidades del campo.

## 1. Afirmación

Sea $0<c\le c_0<1$, $K=cT\ge1$, $M=c^{-1/2}$, $r=-G'(c)$ y $B=K^{1/3}$. En tiempo reducido de unidad $1/c$ y altura de unidad $M$, ponemos para $0\le a<b\le K$
$$
 \begin{gathered}
      x=(i-a)/B^2,\quad y=(j-b)/B^2,\quad
      \delta=(1+b-a)/K,\\
      \mathcal H(i,a;j,b)=
         \frac{H_{M^2 a,M^2 b}(i,j)+r(j-i)-M^2(b-a)v(r)}{M},
      \qquad
      \psi_{B,\delta}(z)=\min\{z^2/\delta,B|z|\}.
 \end{gathered}
$$
Aquí $H$ es la semilla cruda, con $-\infty$ si falta acceso. En el ambiente ordinario de relojes existen $d_0>0$ y una variable $Z\ge1$ tales que, simultáneamente sobre los tiempos y filas,
$$
    \boxed{\displaystyle
       \frac{\mathcal H(i,a;j,b)}B
        \le Z\,\delta^{1/4}(1+|y|)^{1/20}
                                -d_0\psi_{B,\delta}(y-x).}          \tag{1}
$$
Se admite el peso en $x$ en lugar de $y$. Para toda trayectoria, tomando su premio con el mismo centro, la cota sirve también reemplazando $|y-x|$ en el descuento por la oscilación de $(\pi(u)-u)/B^2$ en $[a,b]$, con la trayectoria parametrizada en tiempo reducido. Valen ambos lados de cada salto. El control $Z$ tiene momentos de cada orden fijo acotados uniformemente en $c,K$ con constantes según $c_0$. Se puede trasladar el marco en el espacio y en el tiempo por cantidades deterministas, con la misma cota en ley.

En la línea de densidad fija consultamos `../avances/auditoria_kpz/prueba/60_compacidad.md`, 8d40c343c8410f87, líneas 22–79, con el control de `DEPENDENCIAS.md` de la misma auditoría, 219169a49683d39a, filas K01–03 para 60 y U02 para 61. Esa ruta alternativa prueba (Tramo) con un descuento lineal prefijado en el interior. Usamos el cálculo de cajas de [286] y los resultados ya revisados de curvatura y equilibrio, en particular la entrada interior de [360, §2], 61, (Dos-puntos). Esta mejora no interviene en la obtención de la curvatura ni en la identificación de [360].

## 2. Unidades comunes

Sea $p=r/M$, $V(z)=M(v(Mz)-1)$, $C(z)=V'(z)$, de modo que $C(p)=1$. Para cierta constante $\eta>0$ según $c_0$, en $|z-p|\le2\eta$ los precios $Mz$ son interiores y se tiene
$$
           C(z)\asymp1,\qquad 0<d_1\le V''(z)\le C_1.              \tag{2}
$$
En efecto a $M$ grande esto es [208, (4)] y [325, (3)] pues $p\to -1$. En el resto $M$ varía en un compacto, los precios centrales también dentro del interior por (Inversas) y basta disminuir $\eta$ y usar la curvatura interior en una ampliación.

Para un equilibrio ordinario de precio $Mz$ en el ambiente escribamos
$$
  Y_z(i,s)=M^{-1}(h_i^z(M^2s)+Mz i-M^2s v(Mz)).
$$
Los niveles se anclan al inicio de la comparación. Para $w\ge0$ y cada $q\ge1$ fijo,
$$
 \begin{split}
  \|Y_z(j,t+w)-Y_z(i,t)\|_q
       &\le C_q\big((1+w)^{1/3}+\sqrt{|j-i-C(z)w|}\big),\\
  \left\|\sup_{0\le w\le 2}|Y_z(i,t+w)-Y_z(i,t)|\right\|_q
       &\le C_q .
 \end{split}                                                        \tag{3}
$$
Con $M$ suficientemente grande según $q$ se aplica [286, §2], pues [325, (4)] da $B_z(w)\le C(1+w)^{1/3}$, aumentando la constante para duraciones acotadas por la definición del reloj. Con $M$ menor al umbral de este uso se aplica 61, líneas 13–27, en otro compacto interior que ahora puede depender de $q$. La segunda cota en ese rango se sigue de la primera y la monotonía del crecimiento bruto en duración física acotada con $v(Mz)$ acotada.

## 3. Comparar con la pendiente adaptada a dos cajas

Sea $s\ge1$, $b_s=s^{1/3}$, $r_s=b_s^2$, en un bloque de tiempo reducido de longitud $2s$. Las cajas de índice $l\in\mathbb Z$ tienen $l r_s\le i-u<(l+1)r_s$ en la época $u$ del bloque. En dos cajas de índices $l,e$ ponemos
$$
           D=|e-l|,\qquad h=\kappa\min(D,b_s),\qquad
           z=p+\operatorname{sgn}(e-l) h/b_s
$$
con una constante $\kappa\le\eta$ que fijaremos. En particular $s|C(z)-1|\le C_1 h r_s$.

En una de esas cajas el supremo de las diferencias de $Y_z$ tiene norma $q$ a lo sumo $C_q b_s\sqrt{1+h}$. En efecto parametrizamos la caja por tiempo en unidad $s$ y distancia a su borde izquierdo en unidad $r_s$, tomando pisos. Las aristas de una malla diádica de paso $\lambda\gtrsim1/s$ en esos dos parámetros tienen por (3) costo en norma $q$ a lo sumo
$$
     C_q\big((1+s\lambda)^{1/3}
                              +\sqrt{1+\lambda r_s(1+h)}\big)
                   \le C_q' b_s\sqrt{1+h}\,\lambda^{1/3}.
$$
Se suman los máximos en $O(\lambda^{-2})$ aristas a cada paso para $q>6$. En el último nivel se toma $1/(2s)<\lambda\le1/s$. En cada celda quedan duración reducida acotada y un número acotado de filas, pues $r_s/s\le1$. La segunda cota de (3) y la primera para distancias acotadas dan el costo $C_q$ por celda, $C_q s^{2/q}$ en el máximo de ellas. Se admiten los órdenes menores por monotonía de las normas. Se unen los dos vértices de referencia a igual tiempo con costo $C_q b_s\sqrt{1+D}$ por (3). En consecuencia, en las dos cajas el supremo de diferencias de $Y_z$ cuesta $\le C_q' b_s\sqrt{1+D}$.

Sea $U_{le}$ el supremo de $\mathcal H/b_s$ para tramos entre esas dos cajas en ese bloque. En todo tramo, por la comparación con el equilibrio de [286, (4)] y $C(p)=1$,
$$
 \mathcal H(i,a;j,b)
    \le Y_z(j,b)-Y_z(i,a)
       +(b-a)[V(z)-V(p)-(z-p)]
                         -(z-p)(j-i-b+a).
$$
Se puede iniciar el equilibrio en el inicio del bloque con independencia de sus relojes. El mayorante vale simultáneamente usando el perfil verdadero en cada corte, siempre en los mismos relojes. Las dos últimas contribuciones divididas por $b_s$ están acotadas por
$$
               C_1 h^2-h(D-1)\le C-d_2 D\min(D,b_s)
$$
con $d_2>0$ fijo tomando $\kappa$ suficientemente pequeño. Así, para $e$ fijo,
$$
       \left\|\left(\sup_l
          \{U_{le}+(d_2/2)D\min(D,b_s)\}\right)^+\right\|_q
                                  \le C_q .                         \tag{4}
$$
En efecto el supremo del premio crudo depende sólo de los relojes. Para cada pareja determinista se puede estimar su probabilidad de exceso con el equilibrio correspondiente. A nivel $v\ge2C+1$ la suma es a lo sumo
$$
        C_m\sum_{D\ge0} (1+D)^{m/2}(v+D)^{-m}\le C'_m v^{1-m/2}.
$$
Se usa $m>2q+2$. La misma prueba sirve con $l$ fijo. Como en [286, §3] las cotas se pueden hacer medibles con conos finitos y luego agotar las filas, usando las configuraciones localmente finitas para incluir los límites laterales. Se puede probar primero la cota para todos los tramos en la convención abierta a la izquierda y cerrada a la derecha. En cada caja se acercan luego los extremos desde los lados deseados con las filas fijas, pasando al límite en la cota de (1). Casi seguramente no hay marcas en los dos bordes deterministas de la losa.

## 4. Todas las escalas

A escalas $s=K2^{-k}\ge1$ tomamos bloques de largo $2s$ espaciados por $s$, empezando en cero. Los supremos positivos de (4) están acotados simultáneamente por
$$
                     Z_0\,2^{k/100}(1+|e|)^{1/20}
$$
con $Z_0\ge1$ de momentos uniformes de todo orden fijo. Basta tomar el supremo de los cocientes con esos pesos y usar (4) con un orden mayor que 100 para sumar en $O(2^k)$ bloques y todos los $e$. Incluimos el caso de $l$ fijo. Cada tramo cae en un bloque de la menor escala disponible con $s\ge b-a$, y $s/K\asymp\delta$.

En las cajas del tramo $1+|e|\le C (B/b_s)^2(1+|y|)$. Tras multiplicar por $b_s/B$ el término positivo lleva exponente al menos $1/3-1/100-2/(3\cdot20)>1/4$ en $\delta$. Como $|y-x|\le (D+1)r_s/B^2$, para $D\ge1$
$$
       (b_s/B) D\min(D,b_s)
                    \ge c_2\min\{|y-x|^2/\delta,B|y-x|\}.
$$
Cuando $D=0$ basta pagar $\psi_{B,\delta}(y-x)\le C b_s/B$ en la parte positiva. Esto prueba (1) y la variante con peso inicial.

Finalmente, con oscilación $V_*$ de la trayectoria, se puede cortar en un punto a distancia transversal al menos $V_*/2$ del punto terminal, admitiendo límites laterales. Para los dos tramos usamos la duración mayor en todos los términos, pues esto aumenta el mayorante. Se conserva el descuento del último tramo y el peso en el corte se acota por $(1+|y|+V_*)^{1/20}$. Si el punto elegido es el inicial basta el único tramo. Si es el lado previo de un salto en el tiempo final se puede aproximar por cortes anteriores y mantener en el tramo final el cobro del salto. Las marcas se asignan una sola vez. Para $V_*\ge1$ se tiene $\psi_{B,\delta}(V_*/2)\ge c_3 V_*$ pues $B\ge1$ y $\delta\le2$. Se absorbe así el costo adicional en $V_*^{1/20}$ con la mitad del descuento, a precio $\le C(1+Z_0)^2\delta^{1/4}$. Para oscilación menor que uno basta aumentar la constante de la parte positiva y mantener el descuento por $\psi_{B,\delta}(V_*/2)\ge\psi_{B,\delta}(V_*)/4$. Se usa el corte correspondiente desde la otra punta para el peso inicial. Un salto en el borde inicial incluido se trata por extensión infinitesimal del marco temporal, usando desde el comienzo un bloque envolvente con margen a los lados y las mismas escalas. Esto prueba la versión de trayectorias y (1). $\square$
