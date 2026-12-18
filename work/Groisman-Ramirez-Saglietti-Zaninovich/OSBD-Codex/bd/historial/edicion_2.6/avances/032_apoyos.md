# 032 · Anchura mínima de los apoyos

14 de diciembre de 2026, versión 1. BD lateral clásico de tasa uno en la recta. Usamos 001 v2 §§1–3, 002 v2 §1, 003b v2 §2, 019 v1 §1 y 030–031 v1. El principio de comparar el tamaño de la franja con el ruido de Poisson proviene de avances/objetivo_2/forma/difusivo.md §3 del programa de densidad fija, copia del 14 de diciembre. Aquí la malla de pendientes se contrae en cada paso y queda contenida en el intervalo cuya masa se estudia.

Mantenemos los compactos $K\subset K'$ con margen y la hipótesis (168) en $K'$ de 031, en particular sin hipótesis adicionales lejos de pendiente cero. Sean $\mu$ la medida de segunda derivada de $v$ y $\ell(t)=\log(2+t)$.

## 1. Una iteración de alcance acotado

Fijemos $r\in K$, $h\in(0,1]$ pequeño de modo que $[r-h,r+h]\subset K'$, y $4/T\le h$ con $T\ge4$. Sean
$$
 \begin{aligned}
    \omega&=\mu([r-h,r+h]),\qquad
        B=\ell(T)^3/h+Th\omega,\qquad R=B/h,\\
    c&\in \partial v(r).
 \end{aligned}
$$
Con las notaciones y leyes de (175), para todo $z\in[r-h/2,r+h/2]$, $p\ge1$, $t\le T$, $a\ge1$,
$$
 \begin{aligned}
     \|X_z(t,y;c)\|_p+\|W_t(z;y)-tv(z)\|_p&\le C_p B,\\
     \mathbb P\{\text{algún óptimo a }(y,t)
                         \text{ tiene }D(\pi)>aR\}&\le C_p a^{-p}.
 \end{aligned}
 \tag{182}
$$
Las constantes son uniformes. Toda secante en $[r-h,r+h]$ está a distancia a lo sumo $\omega$ de $c$, pues todas las derivadas laterales allí están entre $v'_-(r-h)$ y $v'_+(r+h)$.

En profundidad $l=0,1,\ldots$ desde $z$ usamos en (169) el paso $h_l=h\,2^{-l-2}$, con coeficiente de contracción $1/4$, mientras $h_l\ge1/T$. La suma de todos los pasos es $h/2$, así que toda la malla permanece en el intervalo original. Se sigue el hijo que maximiza en cada etapa. Los costes acumulados son a lo sumo
$$
     C\sum_{l\ge0}4^{-l}
                \big(\ell(T)^3/h_l+T h_l\omega\big)\le C' B .
$$
Si $m$ es el primer índice con $h_m<1/T$, el resto es $\le C(1+T)4^{-m}\le C'/h$ porque $2^m>Th/4$ y $Th\ge4$. Esto da $U_z(T;c)\le C B$. Para los dos hijos iniciales rige igualmente la suma de costes desde profundidad uno, con factor adicional constante. Por tanto el $U$ inicial de 030 está acotado por $C B$ y el radio inicial por $C R$. Se concluye por (169) y (174).

## 2. Ruido que no puede eliminarse dentro de la franja

Sea $F$ la altura en $y$ al final $T$ desde una de las dos entradas de (182), con ancla inicial determinista o descontando la altura inicial de referencia en $X_z$. Se permiten las correcciones deterministas usadas para $W$ o $X$. Para ambas entradas,
$$
 \begin{aligned}
    \operatorname{Var} F&\ge c_0 T/R,\\
    \sup_x \mathbb P(F\in[x,x+b])&\le
                   C_p a^{-p}+C(1+b)\sqrt{a R/T},
                                  \qquad b\ge0,\ a\ge1 .
 \end{aligned}
 \tag{183}
$$
La primera cota vale incluso para la media de la varianza condicionada en la entrada. En la segunda la probabilidad es incondicional.

En efecto tomemos el conteo compensado con peso uno en $|i-y+c(T-s)|\le aR$ durante toda la duración. Su varianza es a lo sumo $C a RT$ pues $R\ge1$. Tiene media nula incluso condicionalmente en la entrada. Fuera del fallo de (182), en cada instante sin anillo hay al menos un sitio del recinto donde la inserción gana una unidad o más en $F$. Por adición de un punto, la covarianza es por tanto al menos $T(1-C_p a^{-p})$. Se puede restar a $F$ su media condicional en la entrada, pues la prueba es independiente de ella. Se usa Cauchy con $a$ fijo suficientemente grande para obtener el primer renglón. Para el segundo se aplica (106) al recorte de 019 §1 sobre el intervalo indicado y se paga la probabilidad del fallo. No hay que suponer que la ruta que da el máximo sea única.


## 3. Anchura mínima y módulo en direcciones

En los compactos indicados, para $r\in K$ y $h>0$ suficientemente pequeño,
$$
 \begin{aligned}
    \mu([r-h,r+h])&\ge c_1 h^2\,\ell(1/h)^{-6},\\
    v(r+h)+v(r-h)-2v(r)&\ge c_2 h^3\,\ell(1/h)^{-6}.
 \end{aligned}
 \tag{184}
$$
En efecto de los dos controles de varianza de (182)–(183), para la entrada de recta a pendiente $r$, se sigue
$$
                           B^3\ge c_3 T h .
$$
Escribamos $l=\ell(1/h)$. Para una constante $M$ fija grande, tomemos $T=M h^{-4}l^9$. Para $h$ pequeño según $M$, $\ell(T)\le 6l$. Si $\omega\le h^2/(M l^6)$ se tendría
$$
      B\le (6^3+1)l^3/h,\qquad
      c_3 T h=c_3 M l^9/h^3 ,
$$
imposible eligiendo primero $M>(6^3+1)^3/c_3$. Resulta la primera cota. La segunda sigue por la identidad de la diferencia simétrica con la integral de $(h-|s-r|)^+$ contra $\mu(ds)$, usando la primera a radio $h/2$. El mismo argumento insertando $[r+h/4,r+3h/4]$ o su reflejo da, para cualquier $c\in\partial v(r)$,
$$
          v(r+u)-v(r)-cu\ge c_4 |u|^3\ell(1/|u|)^{-6}
 \tag{185}
$$
si $0<|u|$ es suficientemente pequeño. Para ello se aplica (184) en un compacto ligeramente ampliado aún con margen en $K'$ y se integra la derivada de $v$ hasta el extremo. La masa interior ya paga al menos $|u|/4$ por unidad de masa en la parte final del intervalo.

En consecuencia, en un intervalo compacto de direcciones cuyas pendientes estén en el interior del rango de (168) con margen uniforme,
$$
        |R(x)-R(y)|\le C |x-y|^{1/2}
                                \ell(1/|x-y|)^3,\qquad x\ne y.
 \tag{186}
$$
En efecto, si $x<y$ y $d=R(y)-R(x)>0$, el intervalo centrado en el punto medio de las pendientes con radio $d/4$ tiene masa $\mu$ a lo sumo $y-x$ por el orden de los apoyos. Para $d$ pequeño aplicamos (184). Para $d\le\sqrt{y-x}$ ya basta esa cota directa, y en otro caso $\ell(1/d)\le C\ell(1/(y-x))$. Se cubren los $d$ restantes por continuidad uniforme de $R$ en el compacto. La orientación negativa también está incluida. Así se mejora el módulo (13c) sin condiciones en compactos de $\mathcal I$ alejados del conjunto $R=0$. La estimación no excluye que $R$ sea constante en un intervalo.

## 4. Otras consecuencias de la misma comparación

Bajo (176) se obtiene de (175)–(177), por el mismo conteo que en (183),
$$
       \operatorname{Var} W_T(r;y)\ge
         c\,T^{\alpha/(2+\alpha)}
                            \ell(T)^{-3\alpha/(2+\alpha)} .
 \tag{187}
$$
Vale también para $X_r(T,y;c)$, incluso para la media de la varianza debida sólo a los relojes posteriores al corte. En particular en casi toda pendiente interior hay un piso de orden $T^{1/3}/\log(2+T)$ frente a la cota superior $C_r T^{2/3}\log^4(2+T)$ de (178). Las dos potencias de varianza aún son diferentes. La posibilidad $\alpha>2$ de (176) queda excluida ya por (185).

