# Contraste del coeficiente cúbico desde una sola marginal

**Implicación, en el sentido posterior a la identificación.** Esta segunda cuenta de las constantes de III.103 requiere sólo la ley puntual de la semilla con su escala, (CU) y los controles a plazo finito especificados abajo. No debe utilizarse para justificar la ley puntual. La deducción por [E] §10 es independiente de esta dirección lógica. La tasa de desviaciones moderadas que resulta concuerda con la estudiada en [el tomo I](../../objetivo_2/semilla.md).

Usamos la notación de [N095](presion.md). Las direcciones $c$ varían en un compacto interior y se trabaja también en una ampliación de éste, $r=-G'(c)$, $c=v'(r)$. Supongamos (CU) y que para cada sucesión determinista con $m/t=c$ en ese dominio,
$$
      \frac{H^+_{0,t}(0,m)-tG(c)}{\sigma(r)t^{1/3}}
            \ \Longrightarrow\ \xi\sim {\rm TW}_{\rm GUE}
 \tag{GUE-puntual}
$$
con $\sigma$ continua y positiva. No suponemos que se haya determinado $v''$ en cada punto. Además de la geometría usamos (Puentes), el control de acceso, (Presiones) y $\Delta_\lambda\le C\lambda^3$ en la ampliación, resultado del **techo** en (Orden-presión) bajo (CU). En particular este techo se obtiene sólo con (Multiescala), sin (Subir). Probaremos localmente
$$
      \Delta_\lambda(r)=\frac{\sigma(r)^3}{12}\lambda^3+o(\lambda^3),
       \qquad L_c(\lambda)-\lambda G(c)
                         =\frac{\sigma(r)^3}{12}\lambda^3+o(\lambda^3).
 \tag{Dos-coeficientes}
$$

## 1. Una transformada a parámetro fijo

Sea $M(a)=\mathbb E e^{a\xi}$. Por [Dumaz y Virág, teorema 1, fórmula (6), versión 1](https://arxiv.org/pdf/1102.4818v1#page=3) con $\beta=2$ en la convención de (1),
$$
    \log\mathbb P\{\xi>u\}=-\tfrac43u^{3/2}+O(\log u)
                \quad (u\to\infty),\qquad
    \log M(a)=a^3/12+O(\log a)\quad(a\to\infty).
$$
Para lo segundo se minora en el nivel $u=a^2/4$, donde $au-4u^{3/2}/3$ tiene máximo $a^3/12$. Para el techo basta sumar uno e integrar $a e^{au}\mathbb P(\xi>u)$ para $u\ge0$. Hasta $4a^2$ el costo adicional al máximo es polinómico, y después el exponente dominante es $\le-u^{3/2}/2$.

A $t\to\infty$, $\lambda\downarrow0$, $\lambda^3t\to s\in(0,\infty)$, $r\to r_0$ con $m/t=v'(r)$, se tiene
$$
        \mathbb E e^{\lambda[H_{0,t}(0,m)-tG(m/t)]}
                     \ \longrightarrow\ M(\sigma(r_0)s^{1/3}).
 \tag{Transformada-semilla}
$$
Usamos el crudo con peso nulo en fallo, cuya probabilidad tiende a cero. Para la integrabilidad uniforme la segunda potencia tiene media a lo sumo $\exp(t\Delta_{2\lambda}(r))$ al incluir ese desplazamiento en el máximo inclinado hacia la llegada y usar la cota de todo tiempo en (Presiones). El exponente es acotado para $s$ fijo. Este paso impide intercambiar sin control un límite distribucional y una transformada.

Para una sucesión de parámetros con $r\to r_0$ elegimos $k=\lceil cs/\lambda^3\rceil$ y $T=k/c$. Por la recta exacta de (Presiones),
$$
          \liminf\frac{L_c(\lambda)-\lambda G(c)}{\lambda^3}
                  \ge \frac{\log M(\sigma(r_0)s^{1/3})}{s}
                   \quad(s>0).
 \tag{Piso-coeficiente}
$$

## 2. Un techo por partición en celdas

En la misma sucesión, a $s\ge1$ fijo, sean $T,k$ los recién elegidos y $l=\lfloor\lambda^{-2}\rfloor$. Para $d\in\mathbb Z$ escribimos
$$
 p_\lambda(d)=\mathbb E\exp\left\{\lambda
        \max_{\substack{0\le i<l\\k+dl\le j<k+(d+1)l}}
            [H_{0,T}(i,j)+r(j-i)-T v(r)]\right\}
$$
con contribución cero si no hay acceso a ninguna pareja.

Para un plazo de $m$ bloques con destino $mk$, en el corte número $a$ particionamos las filas en intervalos $ak+jl+[0,l)$, $j\in\mathbb Z$. La celda terminal tiene índice cero. Fijada una sucesión de índices con esa terminación, mayoramos el premio centrado de cualquier camino por la suma de los máximos de cada bloque entre las dos celdas correspondientes. Esto relaja la compatibilidad dentro de la celda. El máximo exponencial es menor o igual a la suma de los pesos relajados sobre todas las sucesiones. A sucesión fija, la media del peso es el producto de los $p_\lambda(d)$ por independencia en tiempo y traslación, donde $d$ recorre los saltos del índice. Se suman libremente los $m$ saltos hacia atrás, incluso el primero en tiempo físico porque la entrada es libre. Por Tonelli,
$$
       \mathbb E e^{\lambda(W_{mT}(r)-mT v(r))}
                 \le\left(\sum_{d\in\mathbb Z}p_\lambda(d)\right)^m .
$$
La suma es finita como veremos enseguida. A $\lambda,s$ fijos se envía $m\to\infty$,
$$
       \frac{\Delta_\lambda(r)}{\lambda^3}
            \le\frac1{\lambda^3 T}\log\sum_{d\in\mathbb Z}p_\lambda(d).
 \tag{Techo-coeficiente}
$$

## 3. De una celda a una pareja por dos prolongaciones

Añadimos en cada extremo una losa independiente de duración $t_0=k_0/c$ con $k_0=\lceil c/\lambda^3\rceil$. El punto inicial se fija en $-k_0$ y el final en $k+dl+k_0$. Por (CU) se tiene $B_{t_0}\asymp\lambda^{-1}$ y $R_{t_0}\asymp l$. Para cada $d$ con probabilidad al menos $1/2$, se puede llegar desde ese inicio a **toda** la celda inicial y desde **toda** la celda final a ese destino pagando en cada aumento de tiempo un precio centrado $\ge-C_0/\lambda$. Esto se sigue de (Puentes), Markov y la cota de acceso con constantes uniformes en $d$ por traslación. No hay que exigir el éxito simultáneamente en $d$.

Sea $t=T+2t_0$, $m_d=ct+dl$ entero. Un desplazamiento negativo tiene premio $-\infty$. Por independencia de las losas añadidas y concatenación,
$$
      p_\lambda(d)\le 2e^{2C_0}
          \mathbb E e^{\lambda[H_{0,t}(0,m_d)+r m_d-t v(r)]}.
 \tag{Dos-prolongaciones}
$$
Para dominar la suma, en el segundo miembro usamos el máximo afín a precio $z=r+\lambda\operatorname{sgn}(d)$. El cambio de precio **resta** $\lambda^2 |d| l$ al exponente y agrega $\lambda t[v(z)-v(r)-c(z-r)]\le C\lambda^3 t$ por (CU). Como $t\Delta_\lambda(z)\le C\lambda^3 t$, para $\lambda$ suficientemente chico,
$$
                    p_\lambda(d)\le C e^{C(s+2)-|d|/2}
                  \qquad(d\in\mathbb Z).
$$
Esta dominación se usa sólo a $s$ fijo.

Para cada $d$ fijo la dirección $c_d=m_d/t$ es interior a $\lambda$ pequeño y $r_d=-G'(c_d)\to r_0$. Si $\Gamma$ es una constante de Lipschitz de $v'$ en el intervalo ampliado, por integración de la cota inversa para $-G'$,
$$
        G(c_d)+r c_d-v(r)\le -(c_d-c)^2/(2\Gamma).
$$
Aplicando (Transformada-semilla) al punto con dirección propia $c_d$ y usando $\lambda^3 t\to s+2$, $\lambda^2 l\to1$, obtenemos
$$
 \limsup p_\lambda(d)
    \le 2e^{2C_0} M(\sigma(r_0)(s+2)^{1/3})
                            \exp\{-d^2/(2\Gamma(s+2))\}.
$$
La serie dominante permite sumar los límites superiores. La serie gaussiana es a lo sumo $C_\Gamma\sqrt{s+2}$, como se ve por integración. Por (Techo-coeficiente),
$$
 \limsup\frac{\Delta_\lambda(r)}{\lambda^3}
       \le \frac{\log M(\sigma(r_0)(s+2)^{1/3})+C+\tfrac12\log(s+2)}s.
$$

Ahora se envía $s\to\infty$. Las expresiones de este techo y (Piso-coeficiente) difieren de $\sigma(r_0)^3/12$ en $O(\log(s+2)/s)$. La comparación puntual con la presión libre prueba (Dos-coeficientes) en la sucesión, luego localmente por compacidad y continuidad. El orden de límites ha sido $m\to\infty$, $\lambda\downarrow0$ y finalmente $s\to\infty$. La extensión de dos unidades de tiempo reescalado elimina el costo en número de filas, que al sumar directamente sobre los sitios habría introducido $\log(1/\lambda)$ a $s$ fijo.

## 4. Confirmación de la constante de las desviaciones moderadas

Con $u\to\infty$, $u=o(t^{2/3})$ y $n/t=c$ en el compacto, las mismas premisas dan
$$
 \frac1{u^{3/2}}\log\mathbb P\left\{
         H_{0,t}(0,n)-tG(c)\ge u\,\sigma(r)t^{1/3}\right\}
                \longrightarrow -\frac43 .
 \tag{Moderadas}
$$
Por (Presiones) en esa recta exacta el logaritmo es a lo sumo
$$
     -\lambda u\,\sigma(r)t^{1/3}
               +t\big(L_c(\lambda)-\lambda G(c)\big).
$$
Tomamos $\lambda=2\sqrt u/(\sigma(r)t^{1/3})$, que tiende a cero, y aplicamos (Dos-coeficientes). Para la cota inferior, a $A>0$ fijo grande, repartimos $n$ en $h=\lfloor(u/A)^{3/2}\rfloor$ enteros $n_i$ que difieren en a lo sumo uno. Sus tiempos $t_i=n_i/c$ suman $t$ y tienden uniformemente a infinito, ya que $h=o(t)$. Para el desplazamiento prescrito en cada losa pedimos un exceso de
$$
       u\,\sigma(r)t^{1/3}(t_i/t)
          =(A+o(1))\sigma(r)t_i^{1/3}.
$$
Se conserva exactamente la dirección y la suma de centros. Por (GUE-puntual), para $t$ grande cada probabilidad de éxito es al menos $\mathbb P(\xi>A+1)/2$, por Portmanteau y el acceso con probabilidad tendiente a uno. La independencia y la concatenación dan como límite inferior $A^{-3/2}\log(\mathbb P(\xi>A+1)/2)$. Enviamos $A\to\infty$ y aplicamos el mismo teorema de Dumaz y Virág.

El mismo argumento permite $|n-ct|\le D t^{2/3}$ con centro tangente $t v(r)-rn$ y la misma $\sigma(r)$. Al pasar a la dirección efectiva se corrige el umbral en $O_D(t^{1/3})$ por (CU) y la razón de escalas tiende a uno por continuidad. Para $u\to\infty$ el nuevo parámetro relativo a $u$ tiende a uno. Además $G(c)\ge1$ en direcciones interiores por $v(r)\ge1+r^+$, por lo que aquí el piso $H^+$ en falta de acceso jamás produce una superación a tiempo grande.

Esta deducción confirma el sentido de las constantes en el régimen de la consigna. La normalización $\sigma^3=v''\chi^2/2$ da $\sigma^3/12=v''\chi^2/24$. La prueba anterior sin segunda derivada puntual conserva validez con cualquier escala positiva continua para la que se demuestre (GUE-puntual).
