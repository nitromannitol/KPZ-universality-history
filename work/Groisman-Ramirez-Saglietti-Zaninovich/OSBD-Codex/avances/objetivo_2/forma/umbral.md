# Coalescencia por proyección de un umbral entero

**Sin (CU), localmente uniforme para $r<r_*$.** Para el equilibrio ordinario $\mu_r$ y los antepasados elegidos con uno de los dos desempates extremos comunes de [densidad](densidad.md), escribimos
$$
  \lambda_m(t)=\mathbb P\{I_0(t)\ne I_m(t)\}\qquad(m\ge1).
$$
Demostraremos
$$
 \begin{aligned}
 \lambda_m(t)&\le C\left(\frac{m^2\log^3(2+m)}{1+t}\right)^{1/3},\\
 \lambda_1(t)&\le C_\epsilon (1+t)^{-2/5+\epsilon}
                         \qquad(\epsilon>0).
 \end{aligned}
 \tag{Umbrales}
$$
La primera es particularmente útil para intervalos completos de destinos. La segunda mide el número medio de orígenes por unidad de longitud.

## 1. Una proyección sin cancelaciones

Sean $P_i,Q_i$ los premios desde $i$ en el corte $-s$ hacia $0,m$ en cero, respectivamente. Con la entrada $h$ del equilibrio en el corte, anclada allí, ponemos $F=\max(h_i+P_i)$, $G=\max(h_i+Q_i)$, $Z=F-G$. Esta última variable es $S_m$ a tiempo cero. En las filas con algún acceso, $d_i=P_i-Q_i$ está bien definido, permitiendo infinitos. Es no creciente en la lista de tales filas por intercambio de las continuaciones que se cruzan.

Para cada entero $l$ consideramos la martingala de proyección de $\mathbf1_{\{Z>l\}}$ en los relojes de $(-s,0]$, al crecer $s$. La versión continua a derecha incluye el corte $-s$ y la lista predecible usa $(-s,0]$. Coinciden casi seguramente para $s$ determinista. Sea $g_{il}$ el salto potencial al revelar una marca en $i$ antes de esos relojes. Es la esperanza sobre la entrada independiente del cambio del indicador si se actualiza $h_i$ al principio, pues el perfil en el nuevo corte sigue siendo estacionario. Para las filas sin acceso ponemos $g_{il}=0$. Por isometría,
$$
  E_l(s)=\mathbb E\sum_i g_{il}^2,\qquad
  \int_u^\infty E_l(s)\,ds\le
   R_l(u):=\mathbb E\operatorname{Var}
      (\mathbf1_{\{Z>l\}}\mid\text{relojes de }(-u,0]).
 \tag{EnergiaUmbral}
$$
En efecto la proyección se calcula exactamente promediando la entrada sobre las listas de premios actuales. Es constante entre los cambios de listas. En cada horizonte finito el número de filas con acceso se controla por los dos conos de Poisson y su media es integrable en tiempo. Los saltos son los de la suma compensada y la diferencia continua de variación finita de ambas martingalas se anula. Basta la isometría hasta un horizonte finito y luego tomar límite.

Para cada $i,l$ **la variación del indicador tiene signo fijo** bajo la integral en la entrada. Si $d_i>l$ sólo puede crecer, pues el nuevo término en $G$ al actualizar $h_i$ lleva en $F$ una opción que lo supera en más de $l$. Si $d_i\le l$ sólo puede bajar por la misma comparación en sentido contrario. Con el desempate mínimo, si $I_0=k<I_m=b$ y $Z=l$, entonces $d_k>l$ y $d_b\le l$. La primera es estricta ya que $k$ no realiza $G$. Al insertar una marca en $k$, $F$ aumenta al menos en uno y, si la opción nueva gana en $G$, sigue valiendo el signo estricto. Cambia pues el indicador. Para el desempate máximo tomamos $Z=l+1$. Se tiene $d_k>l$ y $d_b\le l$, pues ahora es estricta la comparación de $b$ en $F$. Actualizar $b$ aumenta $G$ al menos en uno y apaga el indicador.

En los dos casos, si $b-k\le R$ entero, la fila que se actualiza pertenece a una lista determinada por los relojes y $l$, de tamaño $\le R$. En efecto si coexisten los dos lados de $l$ en la lista de $d$, se usa para el mínimo el intervalo de $R$ enteros que termina en la última fila con $d_i>l$, y para el máximo el que empieza en la primera con $d_i\le l$. Si falta un lado se usa la lista vacía. Por el signo fijo, la probabilidad condicional de los cambios considerados en una fila está acotada por $|g_{il}|$. Al sumar las filas y usar Cauchy–Schwarz obtenemos el mayorante $\sqrt{R E_l(s)}$ para esa clase de cambios en probabilidad ordinaria.

Por traslación $\mathbb E(I_m-I_0)=m$ y $\lambda_m$ es no creciente por coalescencia de la regla. Promediando en $t/2\le s\le t$ resulta
$$
        \lambda_m(t)\le m/R+\sqrt{2R/t}\sum_{l\in\mathbb Z}\sqrt{R_l(t/2)} .
 \tag{BalanceUmbral}
$$
Aquí sólo se calcula el indicador en los niveles que corresponden al **valor exacto** de cada realización, y se ha sumado luego sobre los niveles.

## 2. El bloque y la mejora en un sitio

Por [EspacioLibre](momentos_espacio.md) y Markov a orden cuatro, con $b_m=\sqrt m\log^{3/2}(2+m)$,
$$
       R_l(u)\le\operatorname{Var}(\mathbf1_{\{Z>l\}})
                  \le C(1+|l-rm|/b_m)^{-4}.
$$
Así la suma de las raíces es $\le C b_m$. Para $t\ge m^2\log^3(2+m)$ elegimos $R=\lceil (m^2t/b_m^2)^{1/3}\rceil$, con ajuste de las constantes para tamaños pequeños. Esto da la primera cota de (Umbrales), y en el resto basta la cota uno.

Para $m=1$ acoplamos dos entradas independientes a antigüedad $s$ con los mismos relojes. Se tiene
$$
        \sum_l R_l(s)=\tfrac12\mathbb E|\eta_1^1(0)-\eta_1^2(0)| .
$$
Si $\lambda_1(s)\le C(1+s)^{-a}$ con $0<a\le1$, esta última esperanza es
$$
                    \le C_\epsilon(1+s)^{-a/2+\epsilon}.
 \tag{PartirCambios}
$$
En efecto en $1,\ldots,n$, $n=\lceil(1+s)^a\rceil$, separamos en segmentos por todo cambio de cualquiera de los dos antepasados en la lista de destinos $0,\ldots,n$. Los índices de gradiente que unen dos destinos a ambos lados de un cambio se dejan como intervalos de un sitio. Los restantes se agrupan en tramos consecutivos. La partición tiene tamaño $K$ con $\mathbb E K\le1+4n\lambda_1(s)$. En cada tramo sin cambios, por Monge como en [OlvidoLibre](acoplar.md), los módulos de discrepancia se suman como módulo de la diferencia de las sumas. También en los tramos unitarios. Para las dos realizaciones y todos los intervalos $I$ de gradientes en $[1,n]$, la variable
$$
       B=\max_{a'=1,2,\ I}\frac{\big|S^{a'}(I)-r\,|I|\big|}{\sqrt{|I|}}
$$
donde el numerador significa el módulo de $S^{a'}(I)-r\,|I|$, tiene segunda norma $\le C_\epsilon n^\epsilon$ por unión en una norma grande y (EspacioLibre). Se consideran sólo intervalos no vacíos. La suma total de módulos está acotada por $2B\sqrt{nK}$. Se usa Cauchy–Schwarz y traslación y se divide por $n$, dando (PartirCambios).

Por (GradExp) tenemos también $R_l(s)\le C e^{-d|l|}$ a $m=1$. Cortando en $C'\log(2+s)$ y usando Cauchy–Schwarz con la suma de $R_l$ recién calculada,
$$
                \sum_l\sqrt{R_l(s)}\le C_\epsilon(1+s)^{-a/4+\epsilon}.
$$
En (BalanceUmbral) se toma $R=\lceil t^{(1+a/2)/3}\rceil$ para $t\ge1$. Se mejora el exponente a cualquiera menor que $(1+a/2)/3$. Desde $1/3$ se alcanza por iteración cualquiera menor que $2/5$, como se enunció.


## 3. Consecuencias

En (PartirCambios) obtenemos olvido de un sitio a orden $O_\epsilon(t^{-1/5+\epsilon})$. La prueba de (ExtincionLibre) en [densidad §4](densidad.md) da extinción en media a orden $O_\epsilon(t^{-2/5+\epsilon})$ al usar Hölder de orden arbitrariamente grande para las amplitudes de la unidad pasada. La unión sobre $O(1+\log t)$ orígenes se absorbe en la pérdida arbitraria.

Para las dos secantes de [adelantar](adelantar.md), con $h=\min(\alpha,\beta)\le1$, fijamos ahora
$$
     n=\lceil C_0 h^{-2}\log^3(2/h)\rceil,\qquad
     T=C_1 n^2\log^3(2+n).
$$
Por (EspacioLibre) los cuatro bloques tienen las tolerancias de [adelantar §3](adelantar.md) con probabilidad $\ge3/4$ para $C_0$ grande. Por (Umbrales) a $m=2n$ el antepasado es común con probabilidad $\ge3/4$ para $C_1$ grande. Luego (ParesVentana) da
$$
 u_b-u_a\ge \frac n{8T}\ge d\,h^2\log^{-6}(2/h).
 \tag{SecantesUmbral}
$$
En particular, para la aplicación inversa $R=-g'$ de $v'$ y $x,y$ en un compacto de $(0,1)$ se cumple
$$
                 |R(y)-R(x)|\le C_\epsilon |y-x|^{1/2-\epsilon}
                         \qquad(0<\epsilon<1/2).
 \tag{ApoyoUmbral}
$$
Basta tomar el punto medio entre las dos pendientes en (SecantesUmbral) y usar convexidad. Más precisamente, para $\delta=|y-x|>0$ resulta $|R(y)-R(x)|\le C\sqrt\delta\log^3(2/\delta)$. Si la semidiferencia de pendientes $h$ supera $\sqrt\delta$ se usa $\log(2/h)\le\log(2/\delta)$ en (SecantesUmbral), y por debajo es inmediato. Las separaciones que dan $h>1$ se absorben por compacidad y monotonía estricta. Esta mejora reemplaza el exponente menor que $1/32$ de (PotenciaG). El resultado sigue controlando sólo uno de los dos módulos de continuidad.

