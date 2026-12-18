# Todos los soportes en espacio y tiempo

## 1. Distancia local y cambio de índice

Denotamos por $F^Y_{\xi,\eta}(t)$ el soporte cerrado en la recta de $\mathcal M^Y_{\xi,\eta}(t)$ de [saltos visibles](visibles.md). Se observan las posiciones discretas en el marco de la característica, sin interpolar el espacio. Para cerrados $E,F$ escribimos $E\sim_{L,h}F$ si
$$
          E\cap[-L,L]\subset F+[-h,h],\qquad
          F\cap[-L,L]\subset E+[-h,h].
$$
Se comparan puntos interiores con todo el otro cerrado para evitar un artefacto de recorte en las puntas. Los conjuntos vacíos se admiten.

En el acoplamiento de (HorizonteFuerte) hay $e>0$ tal que, salvo probabilidad $\le C S_U^{-e}$, para **todo $T\ge U$** y $L_T=S_T^e$ se tiene
$$
   F^{V^T}_{\lambda_T(\xi),\lambda_T(\eta)}(t)
       \sim_{L_T,S_T^{-e}}\ F^{V^{(T)}}_{\xi,\eta}(t)
        \qquad(|t|,|\xi|,|\eta|\le L_T,\ \xi<\eta).
 \tag{SoportesFuertes}
$$
Aquí $L_T$ denota sólo el radio de este enunciado. Se permiten los pares de versiones en un mismo índice y todos los límites laterales como en [saltos visibles §1](visibles.md). El cambio $\lambda_T$ es el mismo para alturas y soportes en todos los tiempos a tamaño $T$. Se puede exigir simultáneamente (HorizonteFuerte), tomando en su construcción las mismas biyecciones en los tamaños diádicos. Las constantes son uniformes en compactos interiores bajo (CU).

## 2. Una comparación en cada ley

Primero sea $T$ fijo, $Q$ de [saltos visibles §3](visibles.md), $L=Q^{1/4}$ y $h=Q^{-1}$. Cubrimos $[-L,L]$ por intervalos de tiempo $[t_j,t_j+h^3]$ de una malla de paso $h^3$ y ponemos $s_j=t_j-h^3$. Para $|y|\le 2L$, $t\in[t_j,t_j+h^3]$ y todos los índices en $[-2L,2L]$, se tiene en ambas leyes, salvo fallo de probabilidad $\le C Q^{-10}$,
$$
        D^Y_{\xi,\eta}(y-h,s_j)
           \le D^Y_{\xi,\eta}(y,t)
           \le D^Y_{\xi,\eta}(y+h,s_j).
 \tag{BandaCorta}
$$
El nivel aditivo de cada diferencia es el mismo en las dos lecturas, por las anclas de (Bilateral).

Para OSBD tomamos $n=h^2 T^{2/3}$, $n^{3/2}=h^3 T$. Se aplica (Corte) de [equilibrio local §2](../equilibrio_local.md) a los índices extremos $\pm2L$, con tiempo de referencia $T$, parámetro $u=4\sigma L/\tau$ y recintos terminando en $T(t_j+h^3)$. Se puede usar $n$ real en esa prueba. En efecto sólo se divide por $n$ en las cotas de los radios y se leen los relojes entre $T s_j$ y cada destino con duraciones en $[n^{3/2},2n^{3/2}]$. Al tomar una fila de ancla cercana o extremos enteros en los radios se añade a lo sumo una fila en cada redondeo, absorbida por las constantes para $n$ grande. El argumento de (Trayecto) y (Enlace) no requiere duraciones enteras. Se requieren $O(1+L/h^2)$ centros espaciales por intervalo temporal para cubrir los destinos, trasladando los centros sobre las rectas de velocidad $c$. El fallo por centro es $\le C_p L^{-p}$ para todo $p$ fijo. La unión cuesta lo pedido tomando $p$ grande.


En el éxito, por orden de los elegidos en las pendientes, cada destino tiene orígenes de todas las pendientes intermedias en $s_j$ a distancia de $y$ a lo sumo $C L h^2<h/2$ en las coordenadas transversales. Se puede aplicar primero a una lista densa. La evaluación cruzada (Entre) de [transporte §1](../paisaje/transporte.md) lleva la diferencia entre los dos valores en esos orígenes al tiempo inicial $s_j$ a las dos cotas de (BandaCorta), por monotonía espacial, absorbiendo la fase de la red. Se pasa a los límites laterales. Para el continuo de tiempos en OSBD se usan los dos lados de las marcas como en (Corte), o las trayectorias de los valores crudos en las filas de la ventana. Así se obtiene incluso la versión con $h/2$ en los desplazamientos para $Q$ suficientemente grande.

Para el paisaje fijamos todos los parámetros $Q,L,h$ y los intervalos y repetimos la cota discreta con tamaños auxiliares $T'\to\infty$ y esos parámetros fijos. Para $Q$ grande se siguen cumpliendo las restricciones de (Corte) y el radio sigue siendo $\le C L h^2$. Pasamos la desigualdad cerrada en listas finitas de puntos e índices deterministas por (Bilateral) de [direcciones](../paisaje/direcciones.md). El límite tiene la ley de $V^{(T)}$ y no hay saltos en índices deterministas. Agotando densos numerables y usando continuidad en $(y,t)$, continuidad por derecha y límites por izquierda en el índice, resulta (BandaCorta) con el mismo costo conjunto. Se usaron ambas estimaciones marginales sin condicionar en su acierto.

## 3. Transferencia de positividad

Aplicamos (AtomoConTasa) en cada $s_j$ a las celdas espaciales $(ih,(i+1)h]$ que cortan $[-3L/2,3L/2]$. Es una lista de tamaño $\le C(1+L/h^3)(1+L/h)\le Q^{20}$ en el rango admitido. Así el cambio global de índice hace coincidir la positividad de todas esas masas a la vez. En particular cubre $\xi,\eta\in[-L,L]$ y las imágenes están en $[-2L,2L]$.

Fijemos $t$ del intervalo de $t_j$ y un punto $y$ en el soporte de la primera ley en $[-L,L]$. La diferencia tiene incremento positivo en $(y-h,y+h]$. Por (BandaCorta) en esa ley, en $s_j$ el incremento en $(y-2h,y+2h]$ es positivo. Alguna celda de la lista que corta este último intervalo tiene masa positiva y la misma celda la tiene en la otra ley en $s_j$. Ampliarla en $h$ a cada lado da incremento positivo en la segunda ley a tiempo $t$, por (BandaCorta) en sentido inverso para las dos puntas. Hay por ello un punto del soporte de la otra ley a distancia $\le4h$. Invirtiendo los papeles se obtiene la comparación con parámetros $L,4h$. No se eligió el cambio de índice por separado para cada celda.

## 4. Todos los tamaños reales

Usamos la estimación anterior a tamaños diádicos $T\ge U/2$ y las biyecciones del [proceso §2](proceso.md) en esos tamaños, incluyendo los éxitos de (HorizonteFuerte). Para $T'=aT$, $1\le a<2$, se usa
$$
                        \lambda_{T'}(\xi)=a^{1/3}\lambda_T(a^{-1/3}\xi).
$$
Las identidades de reescala de esa nota implican para ambas leyes que el soporte a tiempo $t$ del tamaño nuevo es el soporte del tamaño anterior a tiempo $at$ entre los índices multiplicados por $a^{-1/3}$, con las posiciones multiplicadas por $a^{-2/3}$. La relación vale exactamente para los campos crudos, incluidos los lados de los saltos. Por tanto tomando, por ejemplo, $0<e<\omega/8$ se absorben las constantes, pues $S_{2T}/S_T$ está acotado y tiende a uno. La suma de $C S_T^{-10\omega}$ sobre las potencias de dos consideradas es $\le C' S_U^{-e}$ por comparación con la integral de $\exp(-c u^{1/40})$ en tiempo logarítmico. Esto prueba (SoportesFuertes).

Las comparaciones se obtienen en eventos medibles construidos con las listas de ventanas y las bandas simultáneas. En particular no es necesario postular de antemano continuidad del proceso de cerrados en tiempo para un índice aleatorio. La validez simultánea desde cierto tamaño aleatorio finito sigue al hacer crecer $U$.

