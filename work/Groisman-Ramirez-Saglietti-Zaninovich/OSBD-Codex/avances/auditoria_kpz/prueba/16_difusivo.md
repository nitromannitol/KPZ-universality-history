# Cotas difusivas

Para la ley ordinaria a pendiente $r$, localmente uniforme, probaremos sin (CU)
$$
       \|J_0(t)-jt\|_p\le C_p\sqrt{1+t},\qquad
       \left\|\max_{0\le k\le n}|S_k-rk|\right\|_p\le C_p\sqrt n ,
       \quad 1\le p<\infty.
 \tag{Difusivo}
$$
Esta vez se fija el orden $p$ y se eliminan los logaritmos de la longitud.

## Los dos pesos

Para $Y_t=J_0(t)-jt$, $t>0$, y $p\ge2$ par se tiene
$$
           |\mathbb E[(f_0(t)-j)Y_t^{p-1}]|
                           \le C_p(1+\|Y_t\|_p^{p-2}).
 \tag{Actividad}
$$
Repetimos la comparación de (Pasado) con las mismas elecciones de $D,T$ y un segundo destino a época $z\in[-D,0)$. Al comienzo el costo es acotado y al promediar en $z$ también lo es sustituir la actividad media por $j$. En los bordes aplicamos directamente Hölder y (Gradiente) a $f^2(|Y_t|+2f)^{p-2}$, con el costo del segundo miembro de (Actividad).

Para cada par ordenado que aparece en (Peso-áreas) sea $\nu$ la medida de densidad $I_{ak}$ respecto del producto de tiempo, conteo de filas y ley ordinaria en el intervalo donde se integra el área. Como vimos, tanto los destinos del área como los de $Y_t$ son posteriores a la contracción en cada intervalo relevante. Con $B_i=m_i+K_i$ y $l\ge1$ entero,
$$
 \begin{aligned}
    \nu(B_i\ge l)&\le C e^{-d l},\\
    \int_{\{B_i\le l\}} (|Y_t|+2m_i)^p\,d\nu
                          &\le C l^3\,\mathbb E(|Y_t|+4l)^p .
 \end{aligned}
 \tag{Dos-pesos}
$$
La primera cota se toma en el fondo por (Contacto), trasladando la época anterior de los dos destinos a cero y usando $I_{ak}\le m_i^2$. La segunda es (Niveles-peso) a orden $p+2$ con corte $l$. Su lado derecho se evalúa en la ley ordinaria de llegada.


Para $p=2$ basta la masa total de $\nu$. Para $p>2$ aplicamos Hölder en cada clase $l-1<B_i\le l$, obteniendo
$$
 \begin{aligned}
   \int (|Y_t|+2m_i)^{p-2}\,d\nu
   &\le C\sum_{l\ge1}e^{-2d(l-1)/p}l^{3(1-2/p)}
                                  (\|Y_t\|_p+4l)^{p-2}\\
   &\le C_p(1+\|Y_t\|_p^{p-2}).
 \end{aligned}
$$
Hay un número fijo de pares. De (Peso-áreas) y las estimaciones de los extremos resulta (Actividad).

Sea $m_p(t)=\mathbb E|Y_t|^p$. En el generador de $Y_t^p$, el término con la actividad centrada queda controlado por (Actividad). Para un término de orden $k\ge2$ en la amplitud, Hölder y (Gradiente) dan $C_p\|Y_t\|_p^{p-k}$. Luego
$$
                m_p'(t)\le C_p(1+m_p(t))^{1-2/p}.
$$
La continuidad absoluta local ya se justificó al demostrar (Orden). Integramos la derivada de $(1+m_p)^{2/p}$, lo que demuestra la cota temporal de (Difusivo). (Viaje) da la cota espacial en el extremo. Para el máximo se aplica el encadenamiento diádico de (Orden), ahora sin logaritmos, en un entero par al menos $\max(4,p)$. El paso a todo orden fijo menor se hace por monotonía de las normas.

## Consecuencias antes de conocer la curvatura

Podemos aplicar (Bloque-umbral) y (Secantes) con $L=1$. En los compactos interiores se tiene ahora
$$
          \lambda_m(t)\le C\left(\frac{m^2}{1+t}\right)^{1/3},\qquad
          u_b-u_a\ge d\min(\alpha,\beta)^2,\qquad
          |R(x)-R(y)|\le C\sqrt{|x-y|}.
 \tag{Apoyo-medio}
$$
Para separaciones mayores que uno en el segundo caso basta minimizar la diferencia positiva y continua de secantes en el compacto de ternas con ambas separaciones al menos uno. Para la última cota se toman los precios $R(x),R(y)$ y su punto medio y se usa convexidad.


En particular $\operatorname{Var}S_n$ tiene cota superior de orden $n$ y el piso de (Piso). El perfil linealmente interpolado
$$
                 B_n^r(k/n)=\frac{h_k-h_0+rk}{\sqrt n}
 \tag{Perfil}
$$
es ajustado en $C_{\rm loc}(\mathbb R)$ incluso para pendientes variables en el compacto. Por (Difusivo), sus incrementos entre nodos a distancia $x$ tienen norma $p$ a lo sumo $C_p\sqrt x$. En una celda la interpolación da $C_p x\sqrt n\le C_p\sqrt x$. Separando a lo sumo tres tramos vale la cota general y se aplica el criterio de continuidad de Kolmogórov a $p>2$. En particular sobre compactos la seminorma de Hölder de exponente $1/4$ tiene primera norma uniformemente acotada. Basta sumar, en la malla diádica de paso $2^{-k}$, las normas de los máximos de incrementos vecinos multiplicadas por $2^{k/4}$. A orden ocho el costo es $O(2^{k/8-k/2+k/4})$ a escala $k$. El encadenamiento hasta la primera escala comparable a la distancia de dos puntos da la cota. La identificación de la ley requiere un argumento adicional.

