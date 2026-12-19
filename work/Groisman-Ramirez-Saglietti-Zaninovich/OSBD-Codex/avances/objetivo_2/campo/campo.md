# Una tasa uniforme para el paisaje dirigido

## 1. El acoplamiento

Fijemos un compacto de pendientes interiores bajo (CU), o usemos el [tomo III](../forma/aplicacion.md). Mantenemos $c=v'(r_0)$, $\sigma^3=\chi(r_0)^2 v''(r_0)/2$, $\tau=2\sigma^2/\chi(r_0)$. Sea
$$
 \begin{aligned}
       i(x,s)&=\lfloor cTs+\tau T^{2/3}x\rfloor ,\\
       A_T(x,s;y,t)
        &=\frac{H^+_{Ts,Tt}(i(x,s),i(y,t))
                  +r_0(i(y,t)-i(x,s))-T(t-s)v(r_0)}
                 {\sigma T^{1/3}} .
 \end{aligned}
$$
Hay $\kappa>0$ tal que para todo $T$ suficientemente grande se pueden realizar conjuntamente los relojes de OSBD y un paisaje dirigido $\mathcal L$ de forma que para
$$
              L_T=\exp\left(\kappa(\log T)^{1/40}\right),
$$
salvo probabilidad $\le C L_T^{-70}$, hay acceso simultáneo y
$$
   \sup_{\substack{|x|,|s|,|y|,|t|\le L_T\\ t-s\ge 1/L_T}}
                 |A_T(x,s;y,t)-\mathcal L(x,s;y,t)|\le L_T^{-5}.
 \tag{PaisajeConTasa}
$$
Las constantes son uniformes en dicho compacto. El acoplamiento puede depender de $T$ y de la pendiente. La estimación es para el campo conjunto y comprende las cuatro variables con sus dos tiempos en el mismo ambiente. En particular se conserva si se usa cualquier redondeo de posiciones a distancia acotada en filas, manteniendo la corrección de altura de las filas elegidas. El uso de $H^+$ en el enunciado sólo elige una extensión al fallo de acceso.

Adaptamos la composición en franjas de [87 de la línea del eje](../../../eje/avances/87_tasa_del_campo_en_un_dominio_creciente.md). Aquí los campos se comparan con tiempo físico común y el control de los tiempos entre los de la partición es (ModuloCuatro). No se usa una tasa de aproximación por palabras.

## 2. Construcción en una partición

Tomamos $n$ y $L,\Delta$ de [cuatro variables](cuatro.md). Usamos para $\Lambda=\log(2+n)$ la restricción de (EscalasCampo), reduciendo $\epsilon$ para poder aplicar (HojaAcoplada) de [acoplamiento](acoplar.md) a duración física $T\Delta$ con el mismo $n$. Basta $\log(T\Delta)\ge\tfrac12\log T$.

En cada intervalo $[j\Delta,(j+1)\Delta]$ de la partición que corta a $[-2L,2L]$ se usan copias independientes del acoplamiento. En la red espacial $\mathcal G$ de duración $T$, al multiplicar las posiciones por $\Delta^{-2/3}$ se obtiene la red propia de esa franja. El centro de cada losa es $m((j+1)\Delta)-m(j\Delta)=cT\Delta+O(1)$ para $m(u)=\lfloor cTu\rfloor$. Se trasladan las filas por $m(j\Delta)$ en su construcción. La multiplicación de los precios por $\Delta^{1/3}$ recupera la normalización común. Con esto, en todas las losas y entre todos los nodos de $[-L^5-1,L^5+1]$, el costo por precio es
$$
                         C\Delta^{1/3}n^{-1/2000}
                                 =C\Delta^{1/3}L^{-100},
 \tag{ErrorLosa}
$$
con acceso, salvo probabilidad conjunta $\le C L^{21}L^{-100}$. En efecto la ventana en las unidades de una franja tiene radio $(L^5+1)\Delta^{-2/3}\le L^{200}=n^{1/1000}$ para $L$ grande. El número de franjas es $O(L^{21})$.

Los incrementos del paisaje en los tiempos vecinos de la partición tienen ley producto de las hojas con sus escalas. Se completa a un paisaje de ley correcta con su distribución condicional dadas esas hojas, y se completan los relojes con los de los intervalos temporales restantes. Las leyes están en espacios de Borel estándar. En particular se mantiene la composición simultánea del paisaje también en tiempos distintos de los de la malla. A partir de aquí las estimaciones sobre un solo campo se usan con sus probabilidades marginales sin condicionar en el acierto de las comparaciones.

## 3. Recortar los puntos intermedios de cada composición

Consideremos parejas de tiempos de la malla en $[-2L,2L]$ de duración $w\ge(2L)^{-1}$ y posiciones extremas en radio $2L$ de la red. Para ambas leyes todos los óptimos tienen sus posiciones en los cortes interiores en radio $L^5$, salvo probabilidad $\le C_p n^{-p}$ para cualquier $p$ fijo. En la referencia se maximiza en el continuo. En OSBD hay acceso en las parejas consideradas.

En efecto en la duración completa se obtiene un piso $-C L^3$ por (PisoCaja) de [techos](../cuantitativo/techos.md) con $D=C_0(Lw^{-2/3}+\Lambda^{1/3})$ en unidades de la duración. En cada corte intermedio y en ambos intervalos de duraciones $v$ hasta las puntas se usa (TechoRecta) con $D'=C_1\Lambda^{1/3}$ en unidades de $v$. Si la posición del corte es $z$ con $|z|>L^5$, cada uno de los dos precios queda acotado por
$$
    C v^{1/3}(D')^2+D'v^{-1/3}\big(2L-k(|z|-2L)\big).
$$
Como $\Delta\le v\le4L$ esta cota es menor que $-C L^3$ con cualquier $C$ fijo para $L$ suficientemente grande. Los parámetros se admiten por $L=T^{o(1)}$, y las constantes cubren la unión sobre todos los tiempos y cortes, de tamaño polinómico en $n$. El piso da acceso en OSBD y en ambas leyes basta componer por los tiempos de corte. El supremo continuo en la referencia se alcanza por las mismas cotas y continuidad, o por existencia de geodésicas.

Para los precios de la referencia en cada franja, cambiar las dos posiciones en radio $L^5+1$ en hasta $\Delta_T$ cuesta a lo sumo $n^{-1}$ simultáneamente salvo fallo $\le C n^{-2}$ en todas las franjas juntas. Se aplica (ModuloCaja) en las unidades propias a distancia $\Delta_{T\Delta}$ con radio $\le L^{200}$, $D=C(L^{200}+(\log T)^{1/3})$ y $u=C\sqrt{\log T}$. El factor $L^{200}=T^{o(1)}$ permite tanto el módulo como la unión. Se redondean así los puntos intermedios de una composición óptima del paisaje a nodos de la red en radio $L^5+1$. Los puntos de un óptimo de OSBD ya están en esa red y se pueden usar directamente como candidatos en el paisaje.

Por (ErrorLosa) en los dos sentidos, el error para los precios de las parejas de tiempos de la malla es a lo sumo
$$
                 C L^{21}(\Delta^{1/3}L^{-100}+n^{-1})\le L^{-70}.
$$
La suma se hace en un mismo evento para todas las consultas, ya que se tienen las cotas simultáneas para las dos puntas de cada losa.


## 4. Tiempos y posiciones generales

Tomemos ahora $|x|,|y|,|s|,|t|\le L$ y $t-s\ge 1/L$. En la notación de [cortes](../transiciones/cortes.md) las posiciones que corresponden a los índices $i(x,s),i(y,t)$ son
$$
    \widehat x=\Delta_T(i(x,s)-m(s)),\qquad
    \widehat y=\Delta_T(i(y,t)-m(t)).
$$
Distan de las posiciones reales en a lo sumo $\Delta_T$. Usamos (ModuloCuatro) ampliando las constantes del dominio y los márgenes. Se toma $p=2$ en cada marginal. Se tiene acceso y se puede pasar a tiempos de la malla a distancia a lo sumo $\Delta$, conservando en OSBD las posiciones móviles $\widehat x,\widehat y$ y usando ésas también en el paisaje en los tiempos de malla. Ambas variaciones cuestan en conjunto a lo sumo $2L^{-6}$. Estos nuevos argumentos entran en el §3. Así se obtiene una cota $2L^{-6}+L^{-70}\le L^{-5}$ con costo total de fallo $\le C L^{-79}$. Los eventos de control se pueden tomar medibles y simultáneos como en [cuatro variables §3](cuatro.md). La variación en una cantidad acotada de filas sólo aumenta la tolerancia espacial de redondeo por una constante.

Se elige finalmente $n=\lceil\exp(200000\kappa(\log T)^{1/40})\rceil$ con $200000\kappa<\epsilon/2$. Entonces $L_T\le L$ y se cumple la restricción de §2. Se deduce (PaisajeConTasa).

