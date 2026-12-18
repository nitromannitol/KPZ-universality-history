# La dinámica de una sola unidad y la respuesta a la pendiente

## 1. Eliminar todas las demás unidades

Trabajamos en la ley de [medida invariante](infinita.md), bien $\Pi_\rho$ o bien $\Pi_I$ con $I=(\rho_-,\rho_+]$. La unidad observada tiene número $k$ dentro del sitio cero y posición $X(t)$ tras la evolución conjunta. Formamos ahora **una sola configuración** $\xi$,
$$
          \xi_i=
          \begin{cases}
            \eta_i^+,&i<0,\\
            \eta_0^-+k-1,&i=0,\\
            \eta_i^-,&i>0.
          \end{cases}
$$
Denotamos por $\mathcal D_\rho$ o $\mathcal D_I$ la ley correspondiente. Acoplamos por los mismos relojes las configuraciones $\xi$ y $\xi+\mathbf e_0$, con $\mathbf e_j$ la unidad en el sitio $j$. La segunda tiene en cada tiempo exactamente una unidad más, situada en $X(t)$, y la ley de la primera vista desde ese sitio sigue siendo $\mathcal D_\rho$ o $\mathcal D_I$ respectivamente.
$$
                    \xi^{\rm arriba}(t)=\xi(t)+\mathbf e_{X(t)} .
 \tag{UnaUnidad}
$$
En particular se trata de una partícula de segunda clase en un entorno estacionario visto desde ella. Cuando suena el sitio de la unidad, ésta avanza una fila si y sólo si el gradiente de la primera configuración allí es no negativo, por la diferencia de los dos envíos. La velocidad media en $\mathcal D_\rho$ es $c=v'(\rho)$ y
$$
                      \mathbb P_{\mathcal D_\rho}\{\xi_0\ge0\}=c .
$$
El resultado se obtiene para una ley concreta del entorno. No se presupone que ésta sea la ley ordinaria.

En efecto tomamos niveles enteros de $h^-,h^+$ a tiempo cero y los propagamos. Si $D_i(t)=h_i^-(t)-h_i^+(t)$, las unidades de $i$ corresponden a los enteros en $(D_{i-1}(t),D_i(t)]$. Cada anillo en $i$ baja $D_i$ en la diferencia de envíos, así que estas etiquetas se mantienen por [infinita §2](infinita.md), incluyendo su orden dentro del sitio. Para la unidad inicial de número $k$ en cero la etiqueta es $K=D_{-1}(0)+k$ y se cumple
$$
                     D_i(t)<K\quad\Longleftrightarrow\quad i<X(t).
$$
Las alturas
$$
                 H^a(t)=\max(h^-(t),h^+(t)+a)
$$
evolucionan cada una con sus propios datos iniciales y los mismos relojes, porque la actualización de cada fila conserva máximos y traslaciones en altura. Se puede aplicar la identidad en el cono finito de cada observación. Por integralidad $H^K_i-H^{K-1}_i=\mathbf1_{\{i<X(t)\}}$. El gradiente de $H^{K-1}$ es exactamente la configuración indicada arriba con el sitio y número actuales. Esto prueba (UnaUnidad) y la afirmación de invariancia por [infinita §3](infinita.md). La identidad de probabilidad usa (VelocidadUnidad) y compensación.

## 2. Fórmula por incrementos de una unidad

Para un test acotado $F$ de los gradientes en un conjunto finito $A$ y cada $i$ escribimos
$\nabla_i F(\xi)=F(\xi+\mathbf e_i)-F(\xi)$.
Con $T_i$ la traslación que lleva cero a $i$,
$$
       \frac{d}{d\rho}\mathbb E_{\mu_\rho} F
               =\sum_{i\in A}\mathbb E_{\mathcal D_\rho}
                                          \nabla_i F(T_i\xi).
 \tag{RespuestaUnitaria}
$$
Con $\mathcal D_I$ en su lugar se obtiene la secante exacta entre los dos extremos de $I$. En efecto para cada par de configuraciones ordenadas se cambia la primera lista de valores menores en la segunda de valores mayores, aumentando los sitios de $A$ de izquierda a derecha, y dentro de cada uno de unidad en unidad. Cuando se suma el paso $k$ en el sitio $i$, el test ve los gradientes mayores a la izquierda y los menores a la derecha, y el valor $\eta_i^-+k-1$ en ese sitio antes de sumar la unidad. Telescopar e integrar en $\nu_\rho$ da (RespuestaUnitaria) por (MedidaSalto), traslación y (DerivadaBloque) de [respuesta](respuesta.md). La misma prueba en $\nu_I$ da la secante.

En particular, para $k\in\mathbb Z$,
$$
      \mathbb P_{\mathcal D_\rho}(\xi_0=k)=
            \frac{d}{d\rho}\mathbb P_{\mu_\rho}(\eta_0>k)
$$
tomando el test de la semirrecta. Esto determina la marginal en el sitio de la unidad. Para un bloque mayor la suma sobre posiciones en (RespuestaUnitaria) no separa directamente la contribución de cada posición. No usamos esa fórmula como criterio de unicidad para todo el entorno.
