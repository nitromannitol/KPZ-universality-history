# Identificación del paisaje antes de la curvatura clásica

Esta ruta de contraste utiliza [Tangente y Razones](tangentes.md), las hipótesis de esa nota y la [compacidad en unidades propias](../prueba/26_cuatro.md). Usa el teorema abstracto de comparación de [interfaces](../prueba/70_interfaces.md), [barreras](../prueba/71_barreras.md) y [transición](../prueba/72_transicion.md), con la [referencia](../prueba/73_referencia.md) y el [criterio de salida](../prueba/75_tubos.md). Se verifica aquí la aplicación sin presuponer (CU), sin tasa en (IB) y sin presión exacta. Los resultados se refieren a los relojes ordinarios. Las entradas estacionarias auxiliares son ordinarias e independientes de los relojes futuros.

## 1. Elección de unidades

Para $r\in K\Subset I$ sean
$$
 \begin{aligned}
 c&=v'(r),\qquad b=(\chi(r)/2)^{1/3},\qquad a=b^2,\\
 B&=B_T(r),\qquad R=B^2,\qquad h=1/B,\\
 i&=\lfloor cTs+b R x\rfloor,\qquad j=\lfloor cTt+b R y\rfloor,\\
 A^*_T(x,s;y,t)&=
        \frac{H^+_{Ts,Tt}(i,j)+r(j-i)-T(t-s)v(r)}{a B}.
 \end{aligned}
$$
Se tienen $\chi b/a^2=2$ y $b^2/a=1$. Las unidades $a,b$ se mantienen acotadas con sus inversas. Se toma la interpolación multilineal especificada en (Interpolación-propia) en las nuevas coordenadas. Con la distancia acotada Lipschitz para la topología uniforme en compactos de $s<t$, la conclusión es
$$
  \sup_{r\in K} d_{\rm BL}
  \left(\operatorname{Ley}(\widetilde A^*_T),\operatorname{Ley}(\mathcal L)\right)
                              \longrightarrow0 .
 \tag{Paisaje-propio}
$$
El crudo con piso se aproxima en probabilidad uniforme en compactos y el crudo con $-\infty$ sin acceso también, con probabilidad de fallo de acceso en cada compacto $\le C e^{-dT}$. La uniformidad admite cualquier selección determinista de la pendiente, sin afirmar convergencia conjunta en este parámetro.

## 2. Escala de cada losa

Dada una sucesión determinista, por compacidad se puede extraer una subsucesión con $r$ convergente y campo límite $A$ continuo, estacionario bajo traslaciones, con (Composición-propia) simultánea e independencia en intervalos de interiores disjuntos. Sea $d>0$ fijo. Para el campo reescalado
$$
        P(x,s;y,t)=d^{-1/3} A(d^{2/3}x,ds;d^{2/3}y,dt)
$$
se puede usar exactamente el límite de las aproximaciones a duración $S=dT$ con sus propias unidades $a B_S,b R_S$. En efecto para el valor crudo de $A^*_S$, se tiene la identidad
$$
 A^*_S(x,s;y,t)=\frac{B_T}{B_S} A^*_T
       \left(\frac{R_S}{R_T}x,ds;\frac{R_S}{R_T}y,dt\right).
$$
Por (Razones) los factores de escala tienden a los prescritos y sus cocientes están acotados. La aproximación uniforme en compactos y el teorema de la aplicación continua para reparametrizaciones que convergen localmente de modo uniforme dan la conclusión interpolada. Esto también vale para cualquier otra duración fija. No se comparan aproximaciones con $d$ acercándose a cero a la vez que crece $T$.

En las dos secciones siguientes escribimos $B=B_S(r)$, $R=B^2$, $h=1/B$, $w=w_h(r)$, así $S w=B^2$. Por (Tangente), para todo intervalo acotado de $z$, uniformemente en los precios de trabajo,
$$
 \begin{aligned}
 \frac{S}{B}\{v(r+hz)-v(r)-chz\}&=\frac{z^2}4+o(1),\\
 \frac{S}R\{v'(r+hz)-c\}&=\frac z2+o(1).
 \end{aligned}
 \tag{Taylor-propio}
$$

## 3. Verificación de (Par)

Escribamos $x=A_0+x_0$, $y=A_1+y_0$ en un cuadrado de lado uno, con $m=A_1-A_0$ y $0\le x_0,y_0\le1$. Se fijan el cuadrado y $d$ antes del límite. Sea $\widehat r$ el precio único con $v'(\widehat r)=c+bm w$, que está en la ampliación para $S$ grande. Con $\widehat z=(\widehat r-r)/h$ la segunda línea de (Taylor-propio) y monotonía implican $\widehat z=2bm+o(1)$, pues podemos encerrar la solución entre dos valores acotados según $m$. Se tiene además
$$
                      B_S(\widehat r)/B\longrightarrow1 .
$$
En efecto
$$
   w_h(\widehat r)/w
       =Q'_{r,h}(\widehat z+1)-Q'_{r,h}(\widehat z-1)=1+o(1).
$$
Por tanto $t_{\widehat r}(B)/S\to1$. La relación de las inversas se sigue de (Razones), uniformemente en la ampliación. Esto evita que la constante final crezca con la separación de los cuadrados.

Con $i=\lfloor b R x\rfloor$, $j=\lfloor cS+bR y\rfloor$ trasladamos ambas filas por $-\lfloor b R A_0\rfloor$. Quedan en las ventanas de (Puentes) al nuevo precio, de radio $C R_S(\widehat r)$ con $C$ independiente del cuadrado y $d$ para $S$ suficientemente grande según ellos. El cambio de centro es
$$
 \begin{aligned}
 \frac{S(v(\widehat r)-v(r))-(\widehat r-r)(j-i)}{a B}
  &=\frac{\widehat z^2/4-\widehat z\, b(m+y_0-x_0)}a+o(1)\\
  &=-m^2-2m(y_0-x_0)+o(1).
 \end{aligned}
$$
El resto es uniforme en el cuadrado. Al sumar $(x-y)^2$ queda un término $(x_0-y_0)^2+o(1)$. El control simultáneo de todas las parejas de filas por (Puentes), dividido por $aB$, es de todo orden con constante que no depende de $d,A_0,A_1$ en el límite. Pasamos al supremo límite mediante truncamiento, convergencia de la interpolación y aproximación de los crudos. Esto da (Par) en duración uno para $P$. Por selección arbitraria de $d$ y la identidad de reescalamientos la propiedad vale también para toda duración del campo $P$.


## 4. Verificación de (Est)

Sea $|u|\le1$. Tomemos un equilibrio de pendiente $r'=r+hz$, $z=-2ua/b$, con $h_0(0)=0$. En $x_i=i/(bR)$ la entrada corregida
$$
       F_S(x_i)=\frac{h_i(0)+r i}{aB}
                 =\frac{h_i(0)+r'i}{aB}+2u x_i
$$
converge tras interpolar a $\beta+2u\,\mathrm{id}$, con $\beta$ browniano bilateral de difusividad dos por $\chi b/a^2=2$. Se usa (IB) a $n=\lfloor bR\rfloor$ y un cambio de posición por factor tendiente a uno. Si sólo se da (IB) en $[-1,1]$, basta tomar $n$ un múltiplo fijo del tamaño anterior y aplicar escalamiento browniano en cada compacto. Se obtiene convergencia conjunta con la sección del campo pues las evaluaciones crudas, con piso, usan únicamente los relojes de la losa. En el límite basta una lista densa numerable, por continuidad.

Hacia $j=\lfloor cS+bR y\rfloor$, por (Taylor-propio) se cumple $|j-Sv'(r')|\le C R$ en compactos de $y$. Como en el paso anterior $B_S(r')/B\to1$. El confinamiento hacia un destino fijo después de (Tránsito-propio) deja todos los orígenes en $|x_i|\le L$ salvo costo $C_p L^{-p}$ para $L$ grande. La salida
$$
                    V_S(y)=\frac{h_j(S)+rj-Sv(r)}{aB}
$$
es un máximo de la entrada más el campo **sin piso** en las filas accesibles. Tiene momentos acotados de todo orden para cada $y$ en un compacto, por (Tránsito-propio) y (Difusivo) en $r'$, enlazando con el destino por una diferencia espacial de $O(R)$ sitios. El centrado cambia en $O(B)$ por (Taylor-propio).

En cada lista finita de destinos, para $L$ fijo se pasa al máximo continuo en $|x|\le L$ por convergencia conjunta, acceso simultáneo y densidad de la malla. Al crecer $L$ se usan el confinamiento y (Global) para la sección límite, ya con (Par). Igual que en la aplicación a unidades clásicas, los incrementos finales convergen en ley conjunta a los de la entrada por estacionariedad de los gradientes e (IB), trasladando el ancla hasta $\lfloor cS\rfloor$ y pagando una fila por (Difusivo). La media en el origen pasa por integrabilidad uniforme y
$$
         \mathbb E V_S(0)
          =\frac{S(v(r')-v(r))-(r'-r)\lfloor cS\rfloor}{aB}
          =\frac{z^2}{4a}+o(1)=u^2+o(1).
$$
Se verifica (Est), con media absoluta y con el signo de la pendiente de entrada.

## 5. Tubos, paisaje y semilla

La prueba por cinco premios de [Tubos](../prueba/75_tubos.md) vale con $z=(i-cw_0)/(bR_S)$ a tiempo físico $w_0$ en la fila $i$ y $u=w_0/S$. El entero se recupera en el corte, el salto transversal es $1/(bR_S)=o(1)$ y cada corrección afín se suma exactamente. Las losas se prolongan hasta tiempos $-S,2S$ y se usa la convergencia del campo completo en esas unidades sobre los compactos de los cinco premios. El remuestreo se hace conservando las marcas en tubos deterministas disjuntos para centros a distancia mayor que dos radios. Se extraen conjuntamente los crudos de una red densa con los destinos pedidos. Estos pasos sólo requieren (Par) con constantes uniformes y las propiedades geométricas y de aproximación anteriores. El acoplamiento así construido es independiente del browniano auxiliar.

Por la comparación con la referencia se identifica cada campo límite $A$. La extracción en toda sucesión prueba (Paisaje-propio). Al fijar $c=(k-1)/T$ y $r=-G'(c)$ se obtiene en particular
$$
       \frac{H^+(T,k-1)-TG(c)}{a(r) B_T(r)}
                         \Longrightarrow {\rm TW}_{\rm GUE}
$$
uniformemente en compactos de direcciones interiores, con los mismos argumentos de acceso, momentos y continuidad de la distribución de [GUE](../prueba/76_conclusion.md). En esta vía el valor de la constante queda separado de la identificación. Al usar después (Curvatura), $B_T^3/T\to2v''(r)$ localmente de modo uniforme. Así $aB_T/T^{1/3}\to\sigma$ y $b R_T/T^{2/3}\to\tau$ con $\sigma^3=\chi^2v''/2$ y $\tau=2\sigma^2/\chi$. El cambio final de unidades en el campo se realiza por cociente de alturas y reparametrización transversal de los crudos como en §2, preservando los pisos enteros exactos.

