# Una semilla que exige una primera marca

La semilla de [01](../prueba/01_modelo.md) está disponible al tiempo inicial. Escribiremos $H^\circ$ para el premio llamado $G$ en [C, §13.1](../../../notas/C/OSBD_covarianzas_KPZ.md), a fin de distinguirlo de la forma por tiempo. Para obtener $H^\circ$ se exige que el primer cobro sea en la fila de inicio, de modo que el camino no pueda avanzar hasta después de ese cobro. Se cuentan las permanencias. Si no existe tal trayectoria se asigna $-\infty$. Usamos las mismas convenciones de extremos temporales y de piso, y los mismos relojes que para $H$.

## 1. Un control del error sin (CU)

Sean $T\to\infty$, $r$ en un compacto interior, $c=v'(r)$, $B=B_T,R=R_T=B^2$ como en (Reloj), con exponente inferior $\theta$ para $B$, y
$$
 i=\lfloor cTs+Rx\rfloor,\qquad j=\lfloor cTt+Ry\rfloor .
$$
El supremo siguiente es sobre cualquier compacto fijo de $(x,s;y,t)$, $s<t$. Para $0<\eta<\theta$ y $p\ge1$ fijo afirmo
$$
 \left\|\sup\frac{H_{Ts,Tt}^+(i,j)-(H^\circ_{Ts,Tt}(i,j))^+}{B}
                                                   \right\|_p\le C_{p,\eta}T^{-\eta}.
 \tag{1}
$$
El fallo de acceso para alguno de los dos premios cuesta $\le C e^{-dT}$. Para los premios sin piso la diferencia normalizada está entre cero y $C_\eta T^{-\eta}$ fuera de un suceso de probabilidad $O_m(T^{-m})$ para cada $m$. Todo ello es uniforme en la pendiente, para traslaciones deterministas del marco y para multiplicadores deterministas de las unidades acotados con sus inversas, positivos. No se toma el supremo dentro de la norma sobre las pendientes o traslaciones.

**Acceso.** El argumento de [26](../prueba/26_cuatro.md) compara con intervalos internos de una malla macroscópica fija, dejando un margen de duración. Para una pareja ordenada se necesitan a lo sumo $j-i+1$ esperas exponenciales de tasa uno en filas consecutivas, contando la primera. Su suma cabe en el intervalo interior salvo costo exponencial porque el cociente de filas y duración se mantiene por debajo de uno con margen. Los emisores y receptores son $O(T)$ y no hay que unir sobre los tiempos de consulta. Un nacimiento anterior permite esperar en esa fila.

**Retrasar el inicio sin cambiar de fila.** Sea $L=\log^2(2+T)$ en tiempo físico. Salvo probabilidad $\le C T^2e^{-L/4}$ a $T$ grande, para cada fila inicial y cada fecha $Ts$ hay una marca estrictamente dentro de $(Ts,Ts+L)$. Basta cubrir las fechas por intervalos deterministas de longitud $L/4$ y pedir una marca en cada intervalo completo que pueda usarse. Dado ese evento,
$$
 H_{Ts,Tt}(i,j)\ge H^\circ_{Ts,Tt}(i,j)\ge1+H_{Ts+L,Tt}(i,j).
$$
En la última expresión cambiamos la consulta inicial a $(x-cL/R,s+L/T)$, que da exactamente el mismo piso. Se puede usar un compacto ligeramente ampliado. Elegir $\eta<\gamma<\theta$. Como $R\ge dT^{2\theta}$,
$$
  cL/R\le C L T^{-2\theta}=o((L/T)^{\theta+\gamma}).
$$
Usamos S37, [N178 §8](../lecturas/integral_escala.md), a $\lambda=L/T$. La diferencia entre los dos premios corregidos y divididos por $B$ es en valor absoluto $\le C(L/T)^\gamma$ salvo probabilidad $O_m(T^{-m})$ de cualquier orden, incluido el acceso de ambas consultas. El cambio de centrado al deshacer la corrección cuesta $v(r)L/B\le C L T^{-\theta}$. Ambos términos son $o(T^{-\eta})$. La diferencia con piso está siempre entre cero y $H^+$. Su supremo en unidades de $B$ tiene normas a lo sumo polinómicas por (Palabras) y prolongación de los caminos hacia el extremo de un intervalo determinista que contenga todas las fechas, con $O(T)$ filas terminales. Hölder a orden $2p$ y un costo excepcional de potencia suficiente prueban (1). Las dos caras de una marca se tratan con el mismo margen estricto. La prueba es sobre relojes ordinarios.

## 2. Especialización de [G] §14 a la escala cúbica

Usamos ahora (CU) como hipótesis o como conclusión de J64. En sus compactos ampliados $d h\le w_h\le C h$ y la razón $w_H/w_h$ es comparable a $H/h$ para $H\ge h$. Así en (Radios) se puede tomar $\beta>1$ arbitrariamente próximo a uno y por tanto $\theta<1/3$ arbitrariamente próximo a $1/3$. No se sustituye una desigualdad estricta por una igualdad. Las unidades de (Reloj) son comparables a $T^{1/3},T^{2/3}$. Véanse [22](../prueba/22_escalas.md) y [61](../prueba/61_conversion.md).

En las unidades $T^{1/3},T^{2/3}$ de [G §14](../../../notas/G/OSBD_RepQ_mejora_polinomica.md) el control (1) implica
$$
          \left\|\sup(H^+-(H^\circ)^+)\right\|_p
                           \le C_{p,\epsilon} T^\epsilon
                                  \qquad(\epsilon>0).
$$
Se tiene también la cota del mismo orden con fallo de cualquier potencia para los crudos. Cambiar los multiplicadores de espacio sólo requiere agrandar el compacto de S37.

Para KG1 aplicar S37 con $\gamma=1/4$ y $1/4<\theta<1/3$, a cada $T^{-1/10}\le\delta\le\delta_0$ con $\lambda=\delta$. Se admite incluso una constante fija por $\delta$ en las separaciones espaciales pues $\delta=o(\delta^{\theta+\gamma})$. Llega (EspL) simultáneamente y se obtiene el mismo exponente $1/4$ en los tiempos. En $H^\circ$ se usa la comparación con $H$ eligiendo, por ejemplo, $\eta=1/8$ en (1) con su versión de alta probabilidad. Se absorbe $T^{-1/8}$ en $\delta^{1/4}$ y toda potencia inversa suficientemente alta de $T$ en el fallo $C_q\delta^q$. Los momentos del supremo centrado con piso en ese compacto están acotados por los de (Interpolación-propia), (1) y el cambio de unidades. Hölder sobre las excepciones da la cota en norma de (IncL), incluso a potencia $1/4$. Esto cubre las dos orientaciones y la escala de interpolación, sin suponer una simetría del premio de semilla. Las perturbaciones $K_0T^{-1/3}$ del precio se incluyen en un compacto mayor fijo para todo $T$ suficientemente grande según $K_0$.

Para KG2 se aplica (Interpolación) y la comparación precedente. Ambas interpolaciones tienen los mismos límites conjuntos con el ambiente macroscópico de semilla, pues la distancia se anula en probabilidad. Los campos de semilla tienen composición simultánea, independencia de interiores temporales disjuntos y continuidad por S29–S30. La composición se requiere para el campo límite, sin suponer una composición exacta del premio con nacimiento obligatorio en las dos partes. Si se desea además (ColL) sin identificar el límite, se usa la inclinación de [G L2725–2750](../../../notas/G/OSBD_RepQ_mejora_polinomica.md). Para $m\le y-x\le m+1$, dividir las dos fechas en celdas de lado $1/(1+|m|)$ y fijar en cada una un par admisible $a_*,d_*$. A $m$ fijo, en el límite en $T$, sea
$$
 q_*=\frac{m}{d_*-a_*},\qquad v'(r_*)=c+q_*T^{-1/3}.
$$
Por (CU) el precio existe en la ampliación y $|r_*-r|\asymp_D |m|T^{-1/3}$. Si la primera posición se mantiene acotada, trasladar filas por $l=\lfloor T^{2/3}q_*a_*\rfloor$, y si lo hace la segunda, usar $d_*$ en esa fórmula. Al pasar al precio $r_*$ las posiciones transversales $x-q_*a+l/T^{2/3}, y-q_*d+l/T^{2/3}$ quedan acotadas independientemente de $m$ y los pisos se trasladan exactamente por $l$. Por traslación del ambiente basta una estimación para el supremo de la nueva caja. Para ambas definiciones de premio el cambio de centrado es
$$
  \frac{T(d-a)(v(r_*)-v(r))-(r_*-r)(j-i)}{T^{1/3}}
       \le -d_Dm^2+C_D |m|
$$
por el resto de tangente en $r_*$ y $j-i=T(d-a)v'(r_*)+O_D(T^{2/3})$. El supremo de la caja nueva tiene normas acotadas localmente uniformes en precio. En cada celda pasar a un límite con $m$ fijo usando aproximación de los crudos y la desigualdad de Portmanteau para superación estricta, a umbral $-d_D m^2/2$. Para $|m|$ grande el costo es $\le C_{D,q}|m|^{-2q}$. Multiplicando por el número $O_D((1+|m|)^2)$ de celdas, sumando y agotando en $D$ se obtiene (ColL) simultáneamente en los parámetros pedidos.

## 3. Entradas de la vía por exceso lineal

También se pueden descargar directamente las dos estimaciones de [N011 §1](../lecturas/compacidad.md) bajo (CU). En la notación de esa lectura, $W_w^j(z)-w v(z)$ es el máximo de $Z_z$ desde una fila libre. En (Subdividir) de [25](../prueba/25_excesos.md), tomar $T=w$, $m$ un entero grande fijo, $t=w/m$, y la celda terminal que contiene a $j$. Suprimir el descuento no negativo deja
$$
 \mathbb P\{W_w^j(z)-wv(z)\ge B_t(C_0m+u)\}\le C e^{-d(m+u)}
                       \qquad (u\ge0).
$$
Tomar $m$ de modo que $B_t/w^{1/3}\le C'm^{-1/3}<d/2$ e integrar en $u$. Se obtiene (2) de N011 para todo $w$ suficientemente grande con constantes uniformes. Para (3), a velocidad $k/w$ interior elegir el precio exacto $z$ con $v'(z)=k/w$ y usar (Puente-E) en la pareja de avance $k$. El centro es precisamente $w v(z)-zk=wG(k/w)$. Se usa el piso antes de centrar.

Esto certifica el insumo de esa vía para OSBD sin depender del coeficiente cúbico de la presión ni del paisaje identificado. La afirmación sobre [G] se limita a $B=T^{1/3}$, $R=T^{2/3}$ y multiplicadores fijos o acotados con sus inversas según corresponda. No se extiende esta revisión a todas las escalas de récord de ese capítulo.

