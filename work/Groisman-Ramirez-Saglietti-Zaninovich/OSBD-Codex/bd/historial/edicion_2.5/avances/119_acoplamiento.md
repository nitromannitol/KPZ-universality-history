# 119 · Una realización común para el campo y las geodésicas

15 de diciembre de 2026, versión 1. BD clásico en la recta con adhesión lateral y relojes de Poisson de tasa uno. Se emplean 001 v2 §1, 088 v1 §§1 y 6, 089 v1 §§1–2, 091 v1 §§1–6, 093 v1 §6, 106 v1 §3, 107 v1 §§1 y 4, 109 v1 §§2 y 6, 113 v1 §§3–4 y 118 v1 §6. Se desarrolla la prueba de revisiones/comparacion_paisaje.md v1 §11 con las precisiones de revisiones/control_comparacion_paisaje.md §7. Se distingue la convergencia casi segura de los casi óptimos de la convergencia en normas para los óptimos.

## 1. Unidades y registros de toda la sucesión

Sea $T\to\infty$ cualquier sucesión determinista y sean $q=q_T$ deterministas en un compacto interior con margen. Usamos $c=v'(q)$ y las unidades de (832) con $\chi(q_T)$. También se pueden usar, en todo lo que sigue,
$$
          D_T=s(q)T^{1/3},\qquad L_T=l(q)T^{2/3}
 \tag{874}
$$
con $s,l$ de (801). Por (795) y (801) los cocientes de los dos pares de unidades tienden a uno uniformemente. Se cambia a (874) por reparametrización espacial y multiplicación conjunta de los premios. Los argumentos que no requieren (874) se aplican directamente con (832) y (817).

Escribimos $A_T$ para el campo crudo de (832), $A_T^{\rm int}$ para su interpolación, con las unidades elegidas. El primero tiene valor $-\infty$ en falta de acceso. Sea $b_m$ la caja abierta de consultas con las cuatro coordenadas de módulo $<m$ y $t-s>1/m$, $m\ge2$ entero. Para cada $m$ registramos, además del campo interpolado, el supremo del error absoluto frente al crudo en la caja, infinito si falla el acceso, y los dos supremos
$$
 \begin{aligned}
  Z_{T,m}^1&=\sup\{A_T(x,s;y,t)+k_m|x|:
                          |s|,|t|,|y|<m,\ t-s>1/m\},\\
  Z_{T,m}^2&=\sup\{A_T(x,s;y,t)+k_m|y|:
                          |s|,|t|,|x|<m,\ t-s>1/m\}.
 \end{aligned}
 \tag{875}
$$
Por (655) en la losa de $-mT$ a $mT$ con la punta acotada como referencia, en el primer dominio $A_T(x,s;y,t)\le V_{T,m}-2k_m|x|$ con $k_m>0$ pequeño fijo y $V_{T,m}$ de todas las normas uniformes para $m$ fijo. En efecto el diámetro domina $(L_T/R_T)|x-y|-2/R_T$ en las unidades de 091, siendo $R_T=\sigma_T^2$, y $D_T/\sigma_T,L_T/R_T$ están acotados y separados de cero. Rige el mismo techo con $y$ para el segundo dominio.

Se pueden tomar los supremos sobre cuádruplas racionales. Para cada consulta del abierto se aproximan ambas épocas desde la derecha ajustando las posiciones dentro de los intervalos que redondean a las mismas filas. Por los conos y la finitud local de las marcas se recupera la lectura con la convención $(Ts,Tt]$. Para la punta libre basta agotar por cajas, y los posibles sitios accesibles para las consultas de (875) están en un volumen finito casi seguramente por los conos desde o hacia las filas acotadas, prolongando por espera a los bordes de la losa. Esto prueba también la medibilidad. Se usa la recta extendida compactificada para estos registros escalares.

Los errores de interpolación tienden a cero en probabilidad por (657). Los dos supremos de (875) convergen conjuntamente con el campo a los mismos funcionales de $\mathcal L$. En efecto, con la punta libre restringida a módulo $<n$ basta la convergencia local (873) y el error anterior. Fuera del recorte, el techo es $V_{T,m}-k_m n$ y hay un piso ajustado en una consulta interior fija, salvo fallo de probabilidad tendiente a cero. Así el coste de retirar el recorte en probabilidad tiende a cero con $n$, en límite superior en $T$. Para el paisaje, por (834) y suma de las colas, $V_{2^j}\le 2^{j/2}$ para todo $j$ suficientemente grande casi seguramente, en la notación de esa fórmula. El residuo parabólico es por tanto subcuadrático al alejar una punta, con las duraciones y las otras coordenadas en el rango dado. Los supremos límite son finitos. Aplicando la aproximación en cada lista finita de registros y usando el ajuste coordenada por coordenada se obtiene la convergencia en el producto numerable.

Sea el equilibrio inicial anclado a tiempo cero, independiente del ambiente entero de relojes, incluidos en este acoplamiento los de tiempos negativos. Para la entrada de equilibrio sólo se consideran evoluciones a tiempo positivo. Registramos su interpolación lineal
$$
      e_T(i/L_T)=\frac{h_i(0)-h_0(0)+qi}{D_T}
$$
junto con $\sup_x |e_T(x)|/(1+|x|)^{3/4}$. Convergen al browniano $\beta$ de varianza dos por unidad y al correspondiente supremo. En efecto se aplica (779), (776) y el cambio de unidades de 113, y en radio $2^{j+1}$ la norma del máximo es $\le C_p 2^{j/2}$ por (607). Tras dividir por el peso en la corona cuesta $C_p 2^{-j/4}$, sumable. La independencia de $\beta,\mathcal L$ sigue de la independencia en cada experimento. También contemplamos en la misma muestra el perfil afín de altura $-qi$, con $e_T=0$.

## 2. Un sorteo por celdas

Todos los registros toman valores en un mismo producto numerable de espacios separables completos con una distancia completa compatible y acotada. Para las funciones continuas se usa la topología uniforme sobre compactos. Hay una realización con las leyes originales de los **experimentos**, con todos los registros convergiendo casi seguramente. No hace falta extraer subsucesiones.

En efecto, para cada $j\ge1$ partimos el espacio en celdas borelianas de diámetro $\le 2^{-j}$ con fronteras de masa cero para la ley límite. Basta usar centros densos numerables y radios entre $2^{-j-2}$ y $2^{-j-1}$ con esferas de masa nula, restando en cada bola las anteriores. Refinamos con los niveles precedentes. Para cada ley, empezando por el intervalo unidad, subdividimos la masa de cada celda en intervalos según las masas de sus hijos tomados en un mismo orden. Una variable uniforme común elige una celda en cada nivel, fuera del conjunto nulo numerable de extremos de todas estas subdivisiones. Para cada nivel fijo eventualmente la celda seleccionada del registro discreto coincide con la del límite. Esto se sigue por inducción del nivel anterior y de la convergencia de las masas para cada celda de continuidad, sumando sólo los hermanos precedentes.

Para el límite tomamos el límite de representantes de sus celdas. Existe por completitud y tiene la ley buscada al probar contra funciones Lipschitz acotadas, con error arbitrariamente pequeño a nivel grande. Para el experimento de índice $n$ sorteamos su ley original restringida a la preimagen de la celda elegida a nivel $n$ y normalizada por su masa positiva. Pueden usarse sorteos privados independientes para la lista numerable de celdas de masa positiva. La mezcla conserva íntegramente la ley y por coincidencia en cada nivel fijo y diámetros decrecientes se obtiene la convergencia anunciada. No se requiere independencia entre experimentos de escalas distintas.

En adelante se trabaja sobre un mismo suceso de probabilidad uno. En cada compacto de consultas de duración positiva eventualmente hay acceso simultáneo y convergencia uniforme del campo crudo. Las cotas de (875) para puntas libres valen con constantes finitas de la realización para toda la cola de la sucesión, propiedad que el mero ajuste de alguna constante de cota no habría dado directamente.

## 3. Caminos de déficit despreciable entre extremos móviles

Sean cualesquiera consultas en un compacto como el de §2 y cualesquiera caminos cuyo premio difiera del óptimo entre esas puntas en $o(D_T)$, en la realización considerada. Medimos el premio de un subcamino del sitio $i$ al $j$ por su número de permanencias cobradas más $q(j-i)$ menos $v(q)$ por la duración física, todo dividido por $D_T$. Es aditivo. En tiempo normalizado $u$ usamos el sitio $i_u$ posterior al corte, con la marca atribuida al primer tramo, y la coordenada
$$
                         z_T(u)=(i_u-cTu)/L_T .
$$
Esta posición reproduce la fila exacta. En una punta especificada por redondeo el desajuste entre su coordenada real y la especificada es a lo sumo $1/L_T$.

Para un corte intermedio $(z,u)$ prolongamos hacia atrás el prefijo mediante un óptimo desde $(x,s-1)$ hasta $(x,s)$, donde $(x,s)$ es el inicio. Así el premio del prefijo, de duración incluso arbitrariamente corta, está acotado por
$$
        A_T(x,s-1;z,u)-A_T(x,s-1;x,s)\le C-k|z| .
$$
Se usaron el acceso en compactos, el piso para la segunda lectura y (875) para la primera. Al prolongar hacia delante el sufijo hasta $(y,t+1)$ desde el final $(y,t)$ se obtiene el mismo techo para él. El piso de la trayectoria completa es uniforme por convergencia local y la hipótesis sobre el déficit. Resulta una caja de la realización que contiene todo el recorrido. Las caras izquierdas se controlan por límites laterales.

El premio de cualquier subtramo de $u$ a $v$ está acotado por debajo por $-C$ al restar los techos del prefijo y el sufijo. Para $\delta\in(0,1)$ fijo, su premio está acotado por arriba por
$$
      A_T(z,u-\delta;z',v+\delta)
                  -A_T(z,u-\delta;z,u)-A_T(z',v;z',v+\delta),
$$
donde $z=z_T(u)$ y $z'=z_T(v)$. Se usaron sólo el subtramo y dos prolongaciones óptimas en el mismo ambiente, sin exigir independencia respecto del resto del camino. Si $0<v-u\le\delta$ y $|z-z'|\ge\epsilon$, esta expresión por convergencia en compactos y (834) es a lo sumo
$$
       -\frac{\epsilon^2}{3\delta}
        +C\delta^{1/3}\log^{4/3}(C'/\delta)+o_T(1).
 \tag{876}
$$
Tomando $\delta$ diádico suficientemente pequeño para esa realización, **antes** de tomar $T$ grande, se contradice el piso. Se tiene así precompacidad uniforme tras reparametrizar afínmente los intervalos a $[0,1]$, con todos los límites continuos. Por ejemplo se pueden interpolar los caminos en particiones deterministas del intervalo dado con pasos físicos entre uno y dos, pues la diferencia uniforme con los crudos es $o(1)$.

Si los extremos convergen a $(x,s;y,t)$ y la trayectoria a $\pi$ en $[s,t]$ con esta convención, para cada partición $s=t_0<\cdots<t_d=t$ resulta
$$
      \mathcal L(x,s;y,t)=
      \sum_{j=1}^d\mathcal L(\pi(t_{j-1}),t_{j-1};\pi(t_j),t_j).
 \tag{877}
$$
En efecto, para los cortes correspondientes la suma de máximos parciales está entre el máximo global y éste menos el déficit. Se pasa al límite en la caja de la realización con separación positiva para esa partición. La prueba es determinista y vale para todas las particiones en el evento común. En particular $\pi$ es una geodésica. Para **cada** pareja límite con geodésica única convergen a ella todos estos caminos. En cada pareja determinista hay unicidad casi seguramente por (680), también para una lista numerable prefijada. Para aplicar (680) al paisaje basta fijar una pendiente interior y una subsucesión en la que los cambios de unidades convergen. El límite de 091 es entonces $\mathfrak a\mathcal L(x/\mathfrak b,s;y/\mathfrak b,t)$ en ley, con factores positivos deterministas. Cambiando las unidades de los datos en (680) se obtiene la propiedad para la ley del paisaje y por tanto también en el acoplamiento con precios móviles.

Recíprocamente, dada cualquier geodésica límite, se redondean sus posiciones en una partición diádica y se concatenan óptimos exactos en cada trozo. A partición fija, por (877) y convergencia de las lecturas el déficit normalizado tiende a cero. Aumentando lentamente el nivel de la partición se obtiene una sucesión de tales caminos todavía con déficit $o(D_T)$. Todo límite debe pasar por las posiciones dadas en las fechas diádicas y por tanto es el camino pedido. Esta aproximación permite conservar las fechas y las filas extremas prescritas por el redondeo, al precio de aceptar el déficit.

## 4. Entradas libres

Sea $e=0$ o $e=\beta$ según la entrada sea afín o de equilibrio independiente. Las dos lecturas se consideran a la vez. Uniformemente para destinos en cada compacto de $t>0$ por §§1–2
$$
        e_T(i/L_T)+A_T(i/L_T,0;y,t)
               \le C(1+|i/L_T|)^{3/4}-k|i/L_T|.
$$
Eventualmente hay un piso uniforme tomando el sitio inicial cero. Por tanto todos los orígenes de óptimos y de rutas con déficit normalizado tendiente a cero quedan en una caja fija de la realización. El mismo recorte para el límite se obtiene de la parábola y (834), o pasando el techo al límite en todos los compactos. Para $j=\lfloor cTt+L_T y\rfloor$ se tiene localmente uniforme en $t>0,y\in\mathbb R$
$$
     \frac{h_j(Tt)-h_0(0)+qj-Ttv(q)}{D_T}
              \longrightarrow
         \max_{x\in\mathbb R}\{e(x)+\mathcal L(x,0;y,t)\}.
 \tag{878}
$$
En efecto la malla de orígenes se hace densa en la caja y hay convergencia uniforme a funciones continuas. Cada límite de orígenes casi óptimos maximiza el lado derecho para el destino límite. El déficit entre sus puntas de cada una de estas rutas está acotado por el déficit global, de modo que se aplica §3. Todo camino límite es geodésico desde un origen ganador.

Para cada destino determinista $(y,t)$ hay casi seguramente un solo origen y un solo camino. Basta usar (680) en $[-m,m]\times\{y\}$ con premio $e(x)$ independiente y luego la unión numerable sobre $m$. La mera unicidad para parejas de puntas deterministas no habría permitido usar un origen seleccionado por el mismo campo. Se tiene por tanto convergencia de todas estas rutas para destinos convergentes a cualquiera de una lista numerable determinista, en el mismo acoplamiento.

## 5. Integrabilidad uniforme

En cada caja compacta de duración positiva, el supremo del módulo de $A_T$ con $H^+$ en la lectura tiene momentos de todo orden uniformes en $T$. En efecto (657) controla la cola al nivel $C\rho^{-\theta/8}$ con coste $C_r\rho^r$ para cada $r$ hasta $\rho=1/T$. La versión con otra convención de redondeo se cubre agrandando el compacto, pues la punta en la fila exacta puede leerse con cualquiera de las dos convenciones. Para el resto de la cola se usa Cauchy sobre el fallo de coste $C_r T^{-r}$ en $1/T$. La cota cruda tiene momentos polinómicos en $T$ por 001 §1 al prolongar hasta el borde de la losa por espera y sumar las cotas de listas sobre los $O(T+1)$ sitios posibles de llegada. Se añade el centro de tamaño $O(T+1)$. El argumento cubre la interpolación por ampliación de la caja. En particular el error uniforme respecto del paisaje para estas lecturas converge a cero en todas las normas finitas. No se toman momentos de $-\infty$.

Para (878) la cota superior en norma se sigue del techo de (655) para la punta final, con descuento lineal en $|i|/L_T$, y del registro ponderado de la entrada, de todas las normas por §1. Para la cota inferior usamos el origen cero. Si falla su acceso simultáneo, con probabilidad $O_r(T^{-r})$ para todo $r$, sirve en cada $j$ la ruta vertical desde $j$ con premio físico no negativo. En el compacto de destinos, $|j|\le C(T+1)$, y el centro de la lectura y el registro de la entrada pagan ese fallo por Cauchy. También aquí la convergencia uniforme en compactos vale en todas las normas finitas.

Finalmente, dada una caja de extremos como en §3 o de destinos como en §4, sea $D$ el diámetro de una trayectoria en coordenadas transversales y $E$ su déficit dividido por $D_T$. Por (655) aplicada desde la punta final, su premio normalizado es $\le V-kD$, donde $V$ tiene todas las normas. Para origen libre se suma al techo el premio de la entrada, a lo sumo $V'(1+D)^{3/4}$ con $V'$ del mismo tipo, porque el destino es acotado. Descontando el déficit del piso para el óptimo, demostrado en los dos párrafos anteriores, y absorbiendo la potencia $3/4$, se obtiene simultáneamente
$$
          \sup_u|z_T(u)|\le C(1+D)\le V''+C E ,
                  \qquad \sup_T\|V''\|_p<\infty\quad(1\le p<\infty).
 \tag{879}
$$
Se consideran sólo pares accesibles. En caso de inaccesibilidad puede usarse el segmento auxiliar en coordenadas transversales. Los supremos sobre cajas cerradas pueden dominarse en cajas abiertas ligeramente mayores. Para medir errores del campo crudo frente al continuo se usa la aproximación de §1.

En los casos de unicidad, para cualquier elección medible de **óptimos exactos**, hay convergencia en cada $L^p$ de la distancia uniforme entre las rutas por integrabilidad uniforme de órdenes mayores. Vale también para casi óptimos si además de $E\to0$ casi seguramente se controlan todas sus normas uniformemente. La primera condición sola es insuficiente. Como en revisiones/control_comparacion_paisaje.md §7, a $q=0$, $T_n=n^9$, entre los sitios cero en fechas $0,T_n$, elijamos la óptima salvo en un sorteo independiente de probabilidad $n^{-2}$, donde exigimos visitar $\lfloor T_n/8\rfloor$ a la mitad del tiempo si es accesible en los dos tramos. La inaccesibilidad tiene coste exponencial por 001 §1. Casi seguramente hay optimalidad eventual pero la esperanza de la excursión normalizada domina una constante por $n^{-2}T_n/L_{T_n}$ y diverge.
