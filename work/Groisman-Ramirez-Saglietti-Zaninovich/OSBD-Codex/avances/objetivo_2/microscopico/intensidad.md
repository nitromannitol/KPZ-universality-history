# La intensidad de un salto en dos cortes

## 1. Leyes de Palm a un solo sitio

Bajo (CU), $\rho$ interior, conservamos la [medida de salto](infinita.md) $\nu_\rho$ de intensidad por unidad uno y sus aproximantes $\nu_I$, con $I=(\rho,\rho+\delta]$. Las dos medidas se consideran sobre la pareja de gradientes ordenados $(\eta^+,\eta^-)$ que difiere en algún sitio. Escribiremos $J$ por $I$ o por $\rho$. Las observaciones en cero antes de una marca son
$$
      \omega_0=\eta_0^+-\eta_0^-,\qquad
      A_0=(\eta_0^+)^+-(\eta_0^-)^+ .
$$
Usamos $s$ para el corte espacial y $t$ para el temporal en los subíndices siguientes. Sus intensidades son
$$
 \begin{aligned}
      \lambda_s(J)&=\nu_J(\omega_0>0)=\mathbb E_{\Pi_J}\frac1{\omega_0},\\
      \lambda_t(J)&=\nu_J(A_0>0)=
                         \mathbb E_{\Pi_J}\frac{\mathbf1_{\{A_0>0\}}}{\omega_0}.
 \end{aligned}
 \tag{Intensidades}
$$
Las fórmulas se deducen de (MedidaSalto) porque $0\le A_0\le\omega_0$. En las dos leyes de Palm **por punto**, ponemos respectivamente
$$
        P_{s,J}^\circ=\lambda_s(J)^{-1}\mathbf1_{\{\omega_0>0\}}\nu_J,
        \qquad
        P_{t,J}^\circ=\lambda_t(J)^{-1}\mathbf1_{\{A_0>0\}}\nu_J .
$$
En tiempo ésta es la pareja antes del evento. Al evento se le aplica la actualización de la fila cero y se toman los relojes futuros independientes.

En el equilibrio ordinario de la pareja de intervalo $I$ las intensidades físicas $p_s,p_t$ son $\delta\lambda_s(I),\delta\lambda_t(I)$. El condicionamiento espacial es el usual en un sitio ocupado. En tiempo, al integrar un test del estado justo antes de un evento, se compensa el reloj de tasa uno por su intensidad multiplicada por $\mathbf1_{\{A_0>0\}}$. Por estacionariedad ordinaria esto da la fórmula y por el futuro independiente del reloj la regla de evolución. Asimismo en una medida de salto se puede compensar por Tonelli, usando la invariancia de [infinita §2](infinita.md). El uso de $\nu_\rho$ no supone que tenga masa total finita.

Para ambos cortes $\iota=s,t$, con constantes locales uniformes y algún $\gamma>0$,
$$
 \begin{aligned}
  0<d&\le \lambda_\iota(J)\le1,\\
    |\lambda_\iota(J_1)-\lambda_\iota(J_2)|&\le C \varepsilon^\gamma,\\
  d_{\rm TV}\!\left(P_{\iota,J_1}^\circ|_{[-n,n]},
                       P_{\iota,J_2}^\circ|_{[-n,n]}\right)
                 &\le C\min(1,(\varepsilon\sqrt n)^\gamma).
 \end{aligned}
 \tag{PalmLocal}
$$
Aquí $n\ge1$, $J_1,J_2$ son intervalos o puntos en un mismo tramo de longitud $\varepsilon$ contenido en un compacto interior. La cota superior de las intensidades usa $\int\omega_0\,d\nu_J=1$. La inferior para ambos se sigue de Cauchy–Schwarz, pues la integral de $A_0$ es la secante de $v$ o su derivada, uniformemente positiva por [infinita §3](infinita.md), y $\int A_0^2\,d\nu_J$ es acotada por (MasaCorta) y truncamiento a tamaño uno, ampliando la constante para separaciones mayores mediante los momentos ordinarios. Las comparaciones siguen de (UnidadTV) de [límite](limite.md) al ponderar por los factores acotados de (Intensidades) y dividir por la intensidad. En particular, para $I=(\rho,\rho+\delta]$,
$$
                  p_\iota=\delta\lambda_\iota(\rho)
                                           +O(\delta^{1+\gamma}).
$$
Los mismos valores se obtienen al aproximar desde la izquierda por intervalos que acaban en $\rho$.

## 2. Hasta el siguiente punto

Para cada $J$ y bajo $P^\circ_{\iota,J}$ escribimos $G$ para la distancia al sitio ocupado siguiente a la derecha o el tiempo físico hasta el evento siguiente tras efectuar el envío de cero. Para $b\ge0$ sea
$$
            F_{\iota,J}(b)=\lambda_\iota(J)\mathbb E^\circ_{\iota,J}
                                                   \min(G,b).
$$
En el caso $I$ es exactamente $F_\delta$ de [raíz §3](../unidades/critico.md). En el caso puntual $\rho$ también se obtiene como medida de presencia en un bloque ordinario bajo $\nu_\rho$, interpolando linealmente en el espacio.

Para justificarlo damos dos controles. Primero, para todo $b\ge1$, las leyes locales de Palm de §1 se comparan en toda la observación de la fila cero hasta duración $b$, o en todo el bloque espacial hasta $b$, a costo en variación total
$$
                       C\min(1,(\varepsilon\sqrt b)^\gamma).
$$
En espacio basta redondear hacia arriba. En tiempo se puede fijar la familia común de relojes futuros, incluyendo la marca impuesta en cero. La totalidad de las lecturas hasta $b$ se determina por el intervalo inicial $[-P_b,0]$, con $P_b$ de Poisson de media $b$ como en [espera §3](../saltos/espera.md), incluyendo el valor previo en cero. En efecto para la evolución del gradiente de la fila $i$ intervienen el propio reloj y los envíos de $i-1$. Para recuperar el pasado de la fila cero hasta $b$ buscamos la última marca en $-1$ anterior a $b$, luego la última en $-2$ anterior a la encontrada y así sucesivamente. Cada paso permite obtener también todas las marcas anteriores de esa fila que se necesitan. La longitud tiene la ley anunciada, aun cuando las filas consultadas aquí comienzan en $-1$ en lugar de cero. Se promedia (PalmLocal) para ese rango aleatorio, con mínimo de una fila en la aplicación y usando los momentos del Poisson. Esto prueba la comparación y permite tomar $I\to\rho$ en el lado de Palm a $b$ fijo.

Segundo, para algún $0<\gamma_1\le1$, si $J_1,J_2$ son como en §1,
$$
    |F_{\iota,J_1}(b)-F_{\iota,J_2}(b)|
      \le C
      \begin{cases}
            b\min(1,\varepsilon^{\gamma_1}),&0\le b\le1,\\
            \sqrt b\min(1,(\varepsilon\sqrt b)^{\gamma_1}),&b\ge1 .
      \end{cases}
 \tag{PresenciaTV}
$$
En efecto para $b\le1$ basta la primera comparación hasta tiempo o longitud uno, junto con (PalmLocal). Para $b\ge1$ y $J$ intervalo, en espacio se usa que $F_{\iota,J}(b)$ interpola la medida de presencia en el bloque bajo $\nu_J$. Por (RespuestaTV) de [respuesta](respuesta.md) se obtiene el costo indicado incluso al llevar algún intervalo a un punto.

En tiempo y $J$ intervalo, por la fórmula de espera ordinaria esa cantidad es la integral contra $\nu_J$ de la probabilidad de un evento en $(0,b]$, tomando ahora los futuros ordinarios sin marca en cero. Para los relojes fijos, la lectura depende de la misma ventana de Poisson y se anula si no había discrepancia en la ventana. Así se aplica directamente (RespuestaTV) con una longitud aleatoria $1+P_b$. Al integrar en los relojes se obtiene (PresenciaTV), por los momentos del Poisson. El mismo argumento permite llevar los intervalos a puntos en el lado de la medida de presencia. Queda justificada la doble interpretación de $F_{\iota,\rho}$, pues ambos lados son límites de las correspondientes identidades en intervalos.

En particular $0\le F_{\iota,J}(b)\le C\min(b,\sqrt b)$, y por tanto $P_{\iota,J}^\circ(G>b)\le C b^{-1/2}$ para $b\ge1$. Esto excluye la brecha infinita y mejora la comparación local a
$$
        d_{\rm TV}(\operatorname{Ley}_{\iota,J_1}^\circ G,
                        \operatorname{Ley}_{\iota,J_2}^\circ G)
                              \le C\varepsilon^{\gamma/(1+\gamma)}.
 \tag{BrechaTV}
$$
Se usa la primera comparación hasta $b=\varepsilon^{-2\gamma/(1+\gamma)}$ para $\varepsilon\le1$, con las dos colas para la parte restante. Incluso se puede observar el bloque, o la historia de la fila, hasta incluir el siguiente punto, usando un símbolo de truncamiento en caso de que no haya llegado al horizonte de prueba.

Al pasar con $I=(\rho,\rho+\delta]$ a $\rho$ a cada $b\ge1$ fijo en (ColaPalmRelativa) y (PrimitivaRelativa) de [raíz §3](../unidades/critico.md), resulta para $B=\sqrt{d_0/(\pi\chi)}$ con $d_0=1,c$ respectivamente y $\Lambda_b=\exp((\log(2+b))^{1/40})$
$$
 \begin{aligned}
     \lambda_\iota(\rho) P_{\iota,\rho}^\circ(G>b)
                           &=B b^{-1/2}(1+O(\Lambda_b^{-e})),\\
          F_{\iota,\rho}(b)&=2B\sqrt b\,(1+O(\Lambda_b^{-e})).
 \end{aligned}
 \tag{BrechaInfinita}
$$
La primera igualdad usa variación total a $b$ fijo, por lo que no requiere evitar los átomos de brecha entera. Las dos leyes de Palm a pendiente puntual tienen media de retorno infinita y el umbral de momentos exacto es $1/2$.
