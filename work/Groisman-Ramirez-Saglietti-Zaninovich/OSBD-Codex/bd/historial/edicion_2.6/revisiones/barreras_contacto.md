# Barreras para los contactos de dos grupos en BD bilateral

2026-12-15 02:32:24 -0300 (Santiago), borrador de trabajo, sin arbitraje independiente. Esta nota se ocupa del acoplamiento geométrico. La identidad de respuesta, las cotas de masa de los contactos condicionadas en el exterior, la frecuencia de exteriores regulares y la iteración de los acoplamientos son problemas separados.

Trabajamos con la regla $U$ de [001 v2 §§1–4], Poisson de tasa uno por sitio. Las pendientes $r$ varían en un compacto interior, $c=v'(r)$, y se usan $S,B=B_S,R=B^2$ de [088 v1 §§1–6], salvo cambios de constantes uniformes. Los precios de cada uno de dos grupos de terminales distintos son reales deterministas, y todos los sitios del primer grupo preceden a los del segundo. Basta que los grupos sean finitos y el total de sitios y el diámetro de la unión estén acotados por una potencia del parámetro $n\to\infty$. Para la estimación de truncamiento se usa la entrada en equilibrio $\nu^r$ independiente del futuro, o la recta $-ri$. Para los resultados deterministas los datos se especifican por separado.

El esquema de puertas sigue la demostración a densidad fija en `../avances/auditoria_kpz/prueba/`, en especial 31–32, 38–39 y 45–48. Las modificaciones esenciales para BD son el salto artificial en un corte, los precios que hay que conservar, los certificados de los caminos bilaterales, el carácter móvil del centro, la posibilidad $c=0$ y las completaciones auxiliares de los recintos finitos.

## Lecturas suficientes en una sola marca

Se calcula con el ambiente **sin** la marca de ensayo. A tiempo $u$, sean $H_i$ la entrada al corte y $P_i^e$ el máximo desde allí hasta el grupo $e=1,2$ incluidos sus precios, con valor $-\infty$ si falta acceso. Ponemos $F_e=\max_i(H_i+P_i^e)$ y, en unidades originales,
$$
     A^e_{i,m}=H_{i+m}+P_i^e-F_e,\qquad |m|\le2.
     \tag{P}
$$
Es la lectura con un salto artificial obligatorio de $i+m$ a $i$ en el corte, de premio cero. Un salto de dos sitios no pertenece a la dinámica. Se introduce sólo para leer los datos. Sea $L=(\log n)^3$. Interesa conservar todos los $A$ superiores a $-10L$, manteniendo la información de que los demás no superan ese nivel.

### Separación

Para añadir $U_l$ y determinar el ganador inferior de un grupo antes y después de $U_l$, basta comparar estas opciones con su orden de desempate.
* Se puede usar la fila $i$ sin cobrar, de valor $A^e_{i,0}$ y par de posiciones $(i,i)$.
* Para $|m|\le1$ se puede cobrar en $l$ con valor $A^e_{l,m}+\mathbf1_{m=0}$ y par $(l+m,l)$.

El máximo es no negativo. Los mínimos entre las filas previas y entre las posteriores que dan ese máximo son simultáneamente realizables. En efecto si dos opciones se cruzan, una tiene que usar la marca y la otra ser vertical, por lo cual tienen un punto común antes o después y admiten intercambio. La misma justificación sirve si se completa hacia las dos caras exteriores.

Por tanto la coincidencia de las dos filas antes y su separación en $k,k+1$ después, con $l=k$ o $l=k+1$, están determinadas por (P) recortado inferiormente. Esta es la densidad $\Pi$ de una separación leída por Mecke. No hay aquí recorte superior.

### Densidad de respuesta

Tomamos $p_i=P_i^1$, $q_i=P_i^2-z$ en (554) de [085 v1 §1], absorbiendo cualquier centrado determinista en $z$. Nos interesa la versión de cobro de §2 de allí, con $h_i=H_{i-1}$ en la primera línea de (554) y $h_i=H_i$ en la segunda. En la integración en $z$ usamos la abscisa
$$
                       a=z-(F_2-F_1).
$$
Se construye una versión recortada $\Gamma^\#$ de cada uno de los cuatro sumandos por el siguiente algoritmo, para una arista candidata $k,j=k+1$.

* Exigir $|a|\le L$, $A^1_{k,0},A^2_{j,0}\ge-L$ y $A^2_{j,-1}\ge-2L$. Si se incumple alguna condición, se asigna cero.
* Exigir
$$
        A^1_{k,0}>A^2_{k,0}-a,\qquad
        A^1_{j,0}\le A^2_{j,0}-a.
$$
Son las dos clases de la interfaz. Son detectables con el recorte inferior por las condiciones previas. Al comparar $e=p_k$ y $f=q_j$ se comparan $A^1_{k,0}$ y $A^2_{j,-1}-a$, que usan la misma altura $H_k$. Sea $b=-1$ para $e>f$ y $b=0$ para $e\le f$.
* En cada oferta de (554), restado $F_1$, sustituir $h_{i+t}+p_i$ por $A^1_{i,b+t}$ y $h_{i+t}+q_i$ por $A^2_{i,b+t}-a$, recortando **primero** cada $A$ a $[-10L,10L]$. Esto incluye la convención de reemplazar $-\infty$ por $-10L$. En $R,R_{\ne j},R_{\ne k}$ se usan todas las filas $i\le k$ en la primera clase y $i\ge j$ en la segunda. En efecto por cruce y las dos desigualdades de clase no pueden cambiar de lado las filas viables. Agregar ofertas rayadas a $-10L$ en las inviables no modifica la detección de clase, que se hizo antes. Al formar los máximos se conserva el incremento determinista $+1$ cuando corresponde.

Tomamos como dato la densidad así calculada, trasladando la variable $z$ a $a$. Para cada $a$ hay a lo sumo una arista que pasa los filtros y la suma de las cuatro densidades es $O(L)$. Ningún argumento de exactitud exigirá que los recortes den igual resultado que el original en una muestra condicionada.

En la muestra ordinaria, a corte fijo, la densidad integrada difiere en primera norma de la original en $O_A(n^{-A})$ para cada $A$ fijo, uniformemente en duraciones hasta potencias fijas de $n$. Más precisamente se integra el módulo de la diferencia por arista, sumando en las aristas y los cuatro términos. En efecto, sea $V$ dos más el máximo del módulo de un gradiente de $H$ en las filas accesibles o a distancia cinco de ellas. La cota de cono de [001] y la cola de un gradiente de [085 v1 §3, (559)] dan $\Pr(V>v)\le C n^C e^{-cv}$ por independencia del futuro y la entrada.
 Si $V\le(\log n)^2$, todo cobro original no nulo pasa los filtros por (555) y la comparación de $R$ con el máximo ordinario en [085 v1 §3], incluido $b=-1$. En toda interfaz que pasa los filtros las ofertas de $k,j$ y sus variaciones que intervienen valen al menos $-4L$ tras restar $F_1$. Cada oferta restante con acceso es $\le 2V+L$ por (P). Así los recortes extremos no afectan el resultado, incluso cuando un máximo omite una de las dos filas pues sigue presente la oferta de la otra. Si $V>(\log n)^2$ se integra la cota $C(V^2+L^2)$ por la misma comparación. Se puede después integrar en una ventana temporal de longitud polinómica. La elección de $n$ y $L$ debe ser común en las dos muestras a comparar. Una cota en horizontes infinitos se obtiene únicamente sumando una estimación aparte para las edades mayores.

### Lema de intercambio

Se identifican por traslación dos cajas de iguales dimensiones, con iguales relojes en una porción común. En dos losas breves dentro de la porción y que rodean al corte de ensayo, supongamos lo siguiente para cada grupo relativo $e$. Todo óptimo ordinario de una caja y todo camino de la otra que admita el salto artificial del corte y termine en ese grupo con premio total superior a $F_e-10L$ tienen una marca común en cada losa breve. Se comparan los $F_e$ de sus propias cajas. Entre las caras posteriores de esos encuentros ambos segmentos permanecen en la porción común. Se requiere la hipótesis en los dos sentidos.

Entonces los registros (P) recortados inferiormente a $-10L$ coinciden a lo largo del corte de ensayo. Para aclarar las filas no identificadas por la traslación finita, se pide que todo camino artificial que alcance el umbral pase por la zona común también en el salto. Fuera de esa zona el registro recortado es constante.

En efecto se elige una ruta que realiza un registro $A$ superior al umbral en la primera caja y una ordinaria óptima en la segunda. Tras el intercambio entre los dos encuentros la primera es ordinaria y la segunda admite el salto indicado con su posición fijada. La suma de los premios se conserva, incluidas las ofertas de los extremos que permanecen en las cajas respectivas. Así el primer registro es menor o igual al segundo. Se intercambian los papeles para la desigualdad opuesta. Las rutas óptimas existen en el evento de acceso por cono y finitud de los grupos. También se puede usar aproximación estricta al supremo. Por los cálculos anteriores se identifican tanto $\Pi$ como $\Gamma^\#$ para todo $a$, en particular la integración contra funciones de $a$ comunes. Este argumento exige encuentros de **pares** de caminos en cada puerta. No requiere una marca común simultánea a toda una familia de casi óptimos.

## Insumos para los premios breves

Usaré
$$
  Z=Q+r(y-x)-t v(r)
$$
para el premio físico $Q$ de una trayectoria de duración $t$ de $x$ a $y$. Los sitios son enteros y se permiten omisiones. El acceso conserva el valor $-\infty$ cuando falla. El tamaño de los premios a escala $S$ es $B=B_S=1/h_S$, el transversal es $R=R_S=B^2$. Escribo $U=Z/B$. Las constantes son locales uniformes en $r$. De (619)–(621) de [088] y (624) de [089 v1 §1] se usan
$$
     d(T/t)^\theta\le B_T/B_t\le C(T/t)^\Theta,\qquad
     0<\theta\le\Theta<1/2,\qquad T\ge t\ge t_0,
$$
y $B_t\ge dt^{1/4}$. Disminuimos $\theta$ si hace falta. Se extienden las comparaciones con $B_t=R_t=1$ bajo $t_0$, cambiando las constantes para argumentos $\ge1$.

Como hipótesis de trabajo para esta nota se usa

$$
   \exists m\in\mathbb Z:\quad |m-ct|\le A R_t,\qquad
     \Pr\{H_{0,t}(0,m)+rm-tv(r)\ge\zeta B_t\}\ge p .
   \tag{G}
$$
Aquí $A,\zeta,p>0$ son fijos para $t$ suficientemente grande y el sitio es determinista. La incorporación posterior de [090_ganancia v1 §1, (640)] suministra exactamente (G), sujeto a verificación de aquella nota, tomando el entero más próximo a $ct$ y restringiendo a un solo par. La no degeneración (622) de [089 v1] por sí sola no implica (G).

En una caja de duración $S$ el sistema de coordenadas es
$$
        s=(t-t_C)/S,\qquad x=(i-c_*t-x_C)/R .
$$
Para resultados probabilísticos se puede tomar $c_*=c$. También sirven centros redondeados con $|c_*-c|S=o(R)$ uniforme. Las afirmaciones en un horizonte $h\le S$ cambian por constantes, pues $|c_*-c|h/R_h\le o(1)(h/S)^{1-2\Theta}$ para $h\ge1$, y por debajo se usa el radio unitario. La oscilación $D$ de una ruta es el diámetro de sus coordenadas transversales, incluyendo ambas caras de los saltos. El precio siempre usa $r,v(r)$ exactos. Las fechas fijas no tienen marcas casi seguramente. Cuando $c_*=0$ una frontera espacial puede contener todo un reloj. Se usan recintos cerrados o semicerrados fijados antes del muestreo, y la evitación se refiere a las dos caras de cada salto. Se dejan márgenes estrictos entre las regiones que se requieren independientes.

### Techos y empalmes ordinarios

En una losa ordinaria de duración $S$ fijemos $0<\xi<\theta/8$. Hay $k>0$ y $V\ge1$ de normas de todo orden uniformes tales que para $\Delta=(1+t)/S$ vale simultáneamente en todos sus subintervalos de duración $t$
$$
    U + k\Delta^{-\theta} D\le
              V\Delta^{3\theta/4}(1+|x|)^\xi .
    \tag{T}
$$
Se puede usar cualquiera de las dos puntas $x$ como referencia. Desde toda punta inicial dada hay una conexión que cumple (T) con $-U$ en vez de $U$. También hacia toda punta final dada. Se admite duración cero con las dos caras de una marca. Una losa de duración $aS$ para $a$ fijo en un compacto positivo tiene esta misma propiedad en unidades de $S$ por cambio de constantes.

Doy la prueba para especificar las modificaciones a los capítulos 24–25 de la auditoría de densidad fija. En pieza determinista de largo $u\ge1$, con celdas de ancho $R_u$, sea $b'$ la celda de llegada de un camino y $b$ la de partida. El máximo de $Z/B_u+k_0 |b-b'|$ sobre los caminos de toda la pieza con $b'$ fijo tiene parte positiva de normas uniformes, para $k_0>0$ pequeño. En efecto al cambiar $r$ a $z=r\pm a/B_u$ con $a$ fijo pequeño y el signo del desplazamiento respecto de la característica,
$$
     Z_r/B_u\le Z_z/B_u-a|b-b'|+C .
$$
La corrección usa $u U(r,1/B_u)=R_u$ y convexidad como en [088]. Aquí $U(r,h)$ de dos argumentos es el ancho angular de (620). Por (609) al precio $z$ y el paso $1/B_u$ el máximo a extremo fijo cuesta $O_{L^p}(B_u)$ en cada norma fija, pues $U(z,1/B_u)\le C U(r,1/B_u)$.
 Al maximizar sobre la fila final **dentro** de una celda, la oscilación adicional cuesta $O_{L^p}(\sqrt{R_u})$ por (559) a ese precio. Para $u$ acotado sirve el cono de listas. Con $b$ fijo y $b'$ libre se reserva la mitad del descuento y se suman las colas en $b'$. El máximo por lo tanto cuesta lo mismo en toda norma fija. Para un enlace desde una fila se intenta avanzar $\lfloor cu\rfloor$ y para enlazar hacia una fila se intenta llegar con ese mismo avance. Los déficits máximos sobre la celda tienen las mismas normas por (622), (625) y la malla diádica en el rectángulo de dos extremos, con orden de momento $p>4$. Si falla el acceso se usa la vertical, de coste $O(u+1)$ en un suceso de probabilidad $\le Ce^{-du}$ por (10) y unión sobre las filas.

Partimos la losa por mitades hasta piezas de longitud en $[1,2)$. En el nivel último se aplican esas afirmaciones a todos los subintervalos de la pieza por prolongación vertical para el techo y por espera para el enlace. Tomando el supremo sobre piezas de nivel $j$ y celdas $b$ (o $b'$) tras dividir los costes por $2^{j\theta/16}(1+|b|)^\xi$ se obtiene un $W$ de normas de todo orden, pues las potencias $p$ grandes se suman. Descomponemos cada subintervalo en a lo sumo dos piezas por nivel y los fragmentos extremos. Para el techo se corta previamente en los dos extremos de la oscilación, admitiendo cortes laterales. Sea $D_*$ la suma de los módulos de los desplazamientos transversales de las piezas en unidades de $R$. Paga $D$ para el techo. En una pieza de duración $u$, 
$$
 (B_u/B)(1+|b|)^\xi\le C(u/S)^{\theta(1-2\xi)}(1+|x|+D_*)^\xi .
$$
Se usa la longitud de la pieza madre para un fragmento final. El descuento físico en desplazamiento cambia por $B/B_u\ge d(S/u)^\theta$. Así la suma cobra $d'\Delta^{-\theta}D_*$ y cuesta $CW\Delta^{5\theta/6}(1+|x|+D_*)^\xi$. Se absorbe el término en $D_*^\xi$ por la mitad del descuento y una potencia de $W$ por $\Delta^{3\theta/4}$. En el enlace se concatenan las opciones en orden directo o inverso y al final se suma con el techo del camino obtenido para cobrar $D$, que aquí podría superar $D_*$. Se obtiene (T).

También en losa ordinaria, a escala propia, para cada celda inicial o final de ancho $R$, cualquier $l\ge1$,
$$
   \Pr\{\exists\ \pi \text{ en un subintervalo},\
       \text{con dicha punta en la celda y } U+k'D\ge l\}\le C e^{-dl}.
   \tag{E}
$$
En efecto, para $z=r,r\pm a/B$ y una pareja de celdas $b,b'$ de la escala $R$ se tiene por (T) a precio $z$
$$
 \Pr\{\exists\ \pi:b\to b',\ Z_z/B\ge l\}
          \le C_m(1+l+|b-b'|)^{-m}.
$$
Se ancla el eje en una de las celdas. El cambio de velocidad desplaza a lo sumo $CR$ en toda la losa, y $B_S(z)\asymp B$ por (619)–(621). Para $l=l_0$ fijo grande la suma sobre cualquiera de las dos celdas con la otra fija cuesta a lo sumo $1/2$.

Si $Z_z\ge m(l_0+C_0)B$, con $C_0$ que cubre $1+|z|$, se corta desde la punta indicada en el primer cruce de $l_0 B$, reiniciando el contador cada vez. El premio centrado entre marcas decrece al extender en cualquiera de los dos sentidos. Hay al menos $m$ fragmentos y cada marca de cruce pertenece al fragmento explorado. En una lista de celdas intermedias fija, cada fragmento certifica un suceso creciente por su lista de cobros, incluidos los saltos de pago cero. Las listas son disjuntas. La desigualdad BK de [003_coronas v1 §5] se aplica primero en cajas finitas, luego por agotamiento. Aunque un camino bilateral pueda volver al mismo reloj, los certificados disjuntos usan átomos distintos. En particular la suma de las probabilidades de ocurrencia disjunta sobre las listas de celdas cuesta $2^{-m}$, sumando desde la punta no fijada. Esto prueba la cola exponencial para $Z_z/B$.

Para cobrar $D$, con celda inicial dada cortamos al alcanzar una posición a distancia $\ge D/2$ del inicio. Usamos el precio inclinado con signo adecuado en el prefijo y $r$ en el sufijo. La corrección da en total $\le C-aD/2$ en unidades de $B$. En $h\le D<h+1$ hay $O(h+1)$ celdas posibles de corte. Si $k'<a/4$, algún fragmento supera $d(l+h)-C$. Se suman las colas exponenciales sobre esas celdas y sobre $h$. Con celda final dada se inclina el sufijo y se hace el mismo cálculo desde la salida. Esto demuestra (E).

### Continuidad en los cuatro extremos

En todo compacto de posiciones y fechas con duración normalizada $\ge b>0$, para $1/S\le\rho\le\rho_0$ pequeño, salvo error $\le C_p\rho^p$ para cualquier $p$, hay acceso simultáneo, los máximos centrados y normalizados son de módulo $\le C\rho^{-\theta/8}$ y difieren en $\le C\rho^{\theta/8}$ en consultas a distancia supremo $\le\rho$. En efecto por (625), a fechas fijas, el módulo espacial a radio $h=\rho^{\theta/2}$ cuesta $C_m h^{1/2-2/m}$ en norma $m$ para $m>4$ sobre el compacto. Se cubre con $O(h^{-2})$ cuadrados y dentro de cada uno se usa la malla diádica hasta el espaciamiento de una fila. Para los valores absolutos sirve además (622) en los anclajes. La falla de acceso simultáneo cuesta $\le C e^{-dS}$ por (10), tomando una malla temporal fija con holgura interior y esperando antes y después por vertical. Así, en todas las parejas de fechas de malla de paso $\rho$ separadas por $\ge b/2$, podemos exigir el módulo espacial $\le\rho^{\theta/8}$ y la cota de valor absoluto $\rho^{-\theta/8}$ en un compacto ampliado, al coste anunciado eligiendo $m$ grande. Pedimos también $V\le\rho^{-\theta/8}$ en (T).

En dos consultas cercanas usamos una pareja de fechas de esa malla común interior, dejando huecos de longitud $\le3\rho$ en cada extremo. Los enlaces de (T) en esos huecos pierden $\le C\rho^{5\theta/8}$ y se desplazan $\le C\rho^{13\theta/8}$. Esto da un piso $-C\rho^{-\theta/8}$ en la consulta completa. En cada óptimo se acota por (T) el premio del complemento de cada hueco desde la punta opuesta en $C\rho^{-\theta/8}$, luego el hueco se desplaza $\le C\rho^{7\theta/8}$ y aporta $\le C\rho^{5\theta/8}$. Las puntas interiores del óptimo en una consulta y de los enlaces en la otra distan $\le\rho+2/R+C\rho^{7\theta/8}<h$. Se compara en la malla en ambos sentidos. Denominamos (C) a esta propiedad. Vale también para tiempos reales, sitios redondeados y cortes a ambos lados de las marcas.

## Una ganancia concentrada en una losa breve

Derivo de (G) las dos tasas que permiten usar la exclusión de listas disjuntas **sin** conocer la distribución límite. En una fracción $\delta S$ de la losa de referencia, para cada $l>0$ fijo tomamos
$$
 t=\delta S,\quad b=b_l,\qquad
  l B=t U(r,1/b)/b,\quad N_l=lB/b=t/t_r(b),\qquad
  t_r(b)=b^2/U(r,1/b).
$$
Se entiende $S$ grande después de fijar $\delta$ pequeña. Entonces $lB\ge B_t$, $lB/t\to0$, y la inversión existe por continuidad y crecimiento estricto. Por (619)–(621), al variar $l'\ge l$ con ambos valores en el dominio,
$$
      d(l'/l)^{1+\omega}\le N_{l'}/N_l\le C(l'/l)^{2-\omega}
      \quad\text{para algún } \omega>0 .
      \tag{R}
$$
En efecto $l'/l$ está entre $d(b_l/b_{l'})^{1+\alpha}$ y $C(b_l/b_{l'})^{1+\kappa}$, y la razón de tasas es $(l'/l)(b_l/b_{l'})$. Al comparar con $l_0=B_t/B$, de tasa uno, se deduce que $N_l$ crece entre dos potencias de $1/\delta$ al reducir $\delta$, uniformemente para $S$ grande. Puesto que $B/b=N_l/l$, lo mismo vale para esta última razón.

### Cota inferior en dos puntas prescritas

Para $|y-x-ct|\le 2R_t$ se tiene
$$
              \Pr\{Z(x,y)\ge lB\}\ge e^{-C N_l}.
              \tag{I}
$$
Aquí y en lo sucesivo se usa el máximo real con acceso. Para $m$ entero grande, $J$ entero grande fijo, sea $s=t/((1+J)m)$. Exigimos $m$ éxitos de (G) en serie, con el mismo avance de $\left|d-cs\right|\le A R_s$ en losas deterministas sucesivas. El desplazamiento que falta en tiempo $s'=Jms$ dista de $cs'$ a lo sumo $(A+1)mR_s$ si $m$ es suficientemente grande según $J$, por $2\Theta<1$. Tomamos $\varepsilon>0$ con $(A+1)\varepsilon<\zeta/4$. Por duplicación, cada semiventana de precios de radio $\varepsilon/B_s$ alrededor de $r$ cubre al menos $d\varepsilon^\kappa R_s/s$ en velocidad.
 Elegimos $J$ grande para cubrir la velocidad requerida y $p_0$ en esa ventana con esa velocidad. La compensación de vuelta a $r$ cuesta a lo sumo $\zeta m B_s/4$ por el término lineal y convexidad. Por (622), $B_{s'}(p_0)\le C_J m^\Theta B_s$, y (10), con probabilidad $\ge1/2$ el valor corregido a $p_0$ es al menos $-\zeta m B_s/4$ tomando $m$ grande. El resultado de concatenar da $\zeta m B_s/2$ con probabilidad $\ge p^m/2$. Con $m=\lceil A_0 N_l\rceil$, por $B_{t_r(b)}=b$,
$$
             mB_s\ge d A_0^{1-\Theta}(1+J)^{-\Theta}lB.
$$
Fijamos $A_0$ grande y sigue (I), pues $s\to\infty$ a $\delta$ fija. La prueba no usa el signo de $c$.

### Cota superior y desvíos

En el mismo intervalo de duración completa $t$, exigiendo sólo que el camino toque en algún instante una celda de ancho $R_t$, se tiene
$$
   \Pr\{\exists\pi:\ Z/b'+k D R/(b')^2\ge C_0 t/t_r(b')+u\}
           \le C e^{-d(t/t_r(b')+u)},\qquad
    u\ge0,\quad b_{\min}\le b'\le B_t.
    \tag{S}
$$
En efecto partimos en $m=\lfloor t/t_r(b')\rfloor$ intervalos iguales, de escala de premio $\asymp b'$ y radio $\asymp(b')^2$. A celdas de puntas $i,j$ en esas unidades, (E) y un tercio del descuento para pagar el cambio de celda dan
$$
  \mathbb E\exp\!\left(\lambda\sup_{\pi:i\to j}
          (Z/b'+k D R/(b')^2)\right)\le C e^{-d|i-j|}
$$
para $\lambda,k>0$ pequeños. Un supremo vacío da cero tras exponenciar. En el trozo de toque se reserva otro tercio del descuento y se conserva el factor $e^{-d\,{\rm dist}(i,I)}$, con $I$ la ventana de toque en unidades de la celda del trozo. Se multiplica a secuencia fija por independencia temporal y se suman las dos colas de la secuencia desde ese trozo. La cuenta total cuesta $C^m m(1+R_t/(b')^2)\le C^m m(1+C m^{2\Theta})$. Markov exponencial da (S).

Para $Z\ge lB$ se elige $b'=C_1 b$ con $C_1$ fijo grande, posible para $\delta$ pequeña porque $t/t_r(b)=N_l\to\infty$ al reducirla. Como $t/t_r(b')\le N_l/C_1^2$, el primer término de (S) cuesta $\le lB/(2b')$. Queda
$$
       \Pr\{\exists\pi:\ \text{toque y }U\ge l\}\le C e^{-dN_l}.
$$
Por otro lado, para $D\ge\rho_*>0$ fijo, $U\ge-C_*(1+D)$ y toque de una banda de radio fijo en unidades de $R$, se usa $b'=b$ en (S). El valor a la izquierda del umbral es al menos $kD(B/b)^2-C_*(1+D)B/b$. Tras cubrir la banda con $O(1+R/R_t)$ celdas se obtiene para cualquier $M_*>0$ fijo
$$
      \Pr\{\exists\pi:\ \text{tal excursión}\}
             \le C e^{-d_{\rho_*}(B/b)^2}
             =o_\delta(1)e^{-M_*N_l}.
      \tag{D}
$$

### Un premio que obliga a cobrar la misma marca

Fijemos un centro transversal y un radio $\rho\in(0,1)$ en unidades de la madre. Sean $p_l$ la probabilidad de premio $\ge l$ en la duración completa dentro del radio $\rho$, y $q_l$ la de premio $\ge l$ con ambas puntas en el radio $10\rho$. Entonces, para una lista finita de niveles fijada antes de reducir $\delta$,
$$
      e^{-C N_l}\le p_l\le q_l\le e^{-d N_l},\qquad q_l\le C_2 p_l .
$$
Los extremos se deducen de (I), (S) y (D). En (I) se toman las filas del centro en ambos cortes, admisibles para $S$ grande. En (S) se cubre la ventana con $O_\rho(1+R/R_t)$ celdas y se absorbe este coste. Para comparar $q_l$ con $p_l$ se descarta $D\ge \rho/4$ por (D). Se cubren las entradas con un número absoluto de intervalos de longitud $\le\rho/2$, cada uno de los cuales lleva las trayectorias restantes dentro de una traslación entera de la banda de $p_l$. Las constantes exponenciales son uniformes en la lista y el radio, aunque el umbral de $\delta$ depende de ellos.

Para $l_*>0$ fijo y $\gamma=6/5$ hay $J$ en una lista geométrica fija entre $l_*$ y $C_3 l_*$, y $C_4$ fijo mayor que $\gamma C_3$, tales que
$$
          q_J^2+q_{C_4 l_*}\le C e^{-d' N_{l_*}}p_{\gamma J}.
          \tag{B}
$$
Si fallara el primer término en todos los niveles, $x_l=-\log p_l$ daría $x_{\gamma l}\ge2x_l-d'N_{l_*}-2\log C_2$ en cada uno. Para $d'$ pequeño, en $m$ pasos esto implica $x_{\gamma^m l_*}\ge2^{m-1}dN_{l_*}$, contradicción con (R) para $m$ fijo suficientemente grande porque $\gamma^{2-\omega}<2$. Se fija luego $C_4$ grande por la cota inferior de (R). $J$ se elige según la ley antes del muestreo.

Se distingue la banda de radio $\rho$ (núcleo) y la de radio $10\rho$ (control). Se prueba en la banda de control el suceso siguiente.
* Se tiene el éxito de $p_{\gamma J}$ en el núcleo.
* No hay dos trayectorias de premio $\ge J$ en la banda de control con listas de cobros disjuntas.
* El máximo $V_*$ de premio en toda la duración, restringido a la banda de control a trayectorias que visitan el núcleo, con ambas puntas libres, es $\le C_4 l_*$.

La segunda exclusión falla con probabilidad $\le q_J^2$ por BK a los átomos, la tercera con probabilidad $\le q_{C_4l_*}$. Por (B) el coste conjunto de los tres requisitos en probabilidad inferior es al menos $p_{\gamma J}/2$. Si además se requiere $v\le V_*\le v+\lambda$, para una precisión $\lambda$ fija positiva, se retiene un coste inferior $c_{\lambda,l_*}p_{\gamma J}$ por un $v$ determinista en $[\gamma J,C_4l_*]$, partiendo el rango en intervalos de esa longitud. Los requisitos son medibles dentro de la banda de control, y la cota vale para cualquier centro con la misma convención de malla.

## Receta de una puerta con uno o dos centros

Fijados $A_1,H_{\max},L_1\ge1$, $0<\varepsilon,\pi<1$ y $r_0\in(0,1/10)$, tomamos uno o dos centros en $[-A_1,A_1]$ separados por $10r_0$ o más y premios $H_i\in[H_0,H_{\max}]$ con $H_0$ absoluto según el compacto de precios. En cada losa de duración $\sigma S$, $\sigma$ suficientemente pequeña y $S$ grande según ella, hay un suceso $E$ medible en los radios $r_0$ de los centros, y $G_0$ en la losa completa, con
$$
     \Pr(E)\ge p_\sigma>0,\qquad
     \Pr(G_0^c\mid E)\le\pi .
     \tag{Puerta}
$$
Las cotas son uniformes en los centros, los premios y las traslaciones, y no se condiciona en ninguna lista futura. En $E\cap G_0$ se clasifican todos los caminos de la duración completa.

* Un activo en el centro $i$ se queda en su radio $r_0$ y gana a lo sumo $H_i+\varepsilon$. Existe uno que gana al menos $H_i-\varepsilon$.
* Dos activos de un mismo centro que ganan cada uno al menos su premio pedido menos uno cobran una marca común. Esto subsiste en dos muestras que comparten el radio $r_0$ y la elección del primer componente en ese centro.
* Todo inactivo cumple en cualquiera de sus dos puntas $x$
$$
                         U\le\varepsilon(1+|x|)^\xi-L_1D .
                         \tag{Inactivo}
$$

Componemos $m\ge2$ piezas de duración $\delta S$ y los $m-1$ intervalos conectores de igual longitud entre ellas. Se toma $\delta<\sigma/(2m)$. En las piezas se usan núcleos de radio $b_0/10$ y bandas de control de radio $b_0$. En la primera pieza se exige el ensayo de (B) con $l_*=20$, de modo que $v\ge J+4$. Elegimos $H_0>20 C_4+2$. Para las demás se usa $l_*=\varepsilon/(100C_4)$, y se elige $m$ tan grande que $(m-1)\gamma l_*>H_{\max}$. Tomamos $\lambda$ con $(2m-1)\lambda\le\varepsilon/100$. En cada centro se retiene la primera pieza y luego suficientes pequeñas para que la suma de los $v$ llegue por primera vez a $H_i$. Se excede en $\le\varepsilon/100$. En las restantes se pide en el radio de control sólo el enlace entre los dos sitios de los cortes más cercanos al centro, de premio $\ge-\lambda$. Todas las decisiones se toman antes del sorteo.

En los conectores pedimos el enlace entre todas las puntas del radio de control, con premio $\ge-\lambda$ y sin salir del radio $r_0$. Su probabilidad es $\ge1/2$ por centro si $\sigma$ es suficientemente pequeña y después $b_0$ es pequeño, $mb_0\le r_0/10$ y $b_0\le(\sigma/(2m))^{2\Theta}$. En efecto los extremos quedan en un compacto propio, por (622), (625) y la malla espacial el coste conjunto tiende a cero en unidades madres, y se descuenta el escape por (D) o (T). Para las piezas omitidas se tiene también probabilidad $\ge1/2$ al reducir $\delta$ después de $b_0$, usando las mismas cotas para el par prescrito. La intersección $E$ de todos los ensayos locales tiene probabilidad positiva uniforme a parámetros fijos por independencia de regiones y (I), (B), (R).

Para cada trozo completo (pieza o conector), llamamos localizado a un segmento que visita un núcleo exigido en esa pieza y tiene $D<b_0/2$. No hay tales segmentos en conectores. Como $G_0$ exigimos en todos los demás segmentos de duración completa del trozo
$$
                   U\le e_0(1+|x|)^\xi-L'D
$$
en ambas puntas, con $e_0$ pequeño y $L'$ grande fijados antes de $\sigma$, según las constantes de este lema.

Si el segmento evita todos los núcleos exigidos en su pieza, podemos sustituir esos núcleos por copias ordinarias frescas. Dado $E$, la ley de la pieza así completada tiene densidad acotada respecto de la ordinaria por una constante independiente de $\delta,b_0,\sigma,S$. En efecto para mayorar una integral no negativa en el complemento sólo retenemos en cada núcleo el éxito de $p_{\gamma J}$, independiente de ese complemento y de los relojes frescos. En el denominador se cancela el producto de esas probabilidades salvo los factores fijos de las selecciones de $v$ y de los enlaces omitidos. En un conector basta una densidad cuatro. Para la losa corta de duración $aS$ propia del trozo, el cambio de unidades en (T) da para todos los segmentos completos
$$
              U\le C V a^{\theta(1-2\xi)}(1+|x|)^\xi
                               -k_1 a^{-\theta}D .
$$
La falla requerida es por lo tanto arbitrariamente rara, primero en conectores al reducir $\sigma$ y luego en piezas al reducir $\delta$. Para los segmentos que visitan un núcleo exigido y tienen $D\ge b_0/2$ se aplica (D). El coste de condicionar en los requisitos de esa pieza es $\le C\exp(C'N_{l_*})$ por (R), (I) y la lista finita, aun con dos centros. Se absorbe por (D) reduciendo $\delta$. La suma sobre los trozos da $\Pr(G_0^c\mid E)\le\pi$.

Un activo en $i$ permanece en su radio $r_0$ y tiene algún segmento localizado en el centro. La concatenación de los $V_*$ con los enlaces en piezas omitidas y conectores es activa por $G_0$, y gana $\ge H_i-\varepsilon$. Un activo sólo puede localizarse en su centro. Sumando los techos $v+\lambda$ y los aportes de los segmentos no localizados se obtiene $U\le H_i+\varepsilon$. Si alcanza $H_i-1$, su primer segmento tiene que alcanzar $J$, pues $v\ge J+4$ allí. Dos de ellos comparten marca por (B), con los mismos relojes en el radio y el mismo ensayo.

Para un inactivo, los premios localizados totales están acotados por $M_0=2(H_{\max}+\varepsilon)+2$. Si los hay, ha salido del radio de uno de los centros de cobro, así $D\ge r_0-b_0$ y se conserva un descuento sobre las oscilaciones no localizadas de al menos $L'(D-mb_0)\ge 3L'D/4$. Sin localizaciones se conserva $L'D$ sin añadir $M_0$. Todas las puntas intermedias están a distancia $\le D$ de una punta $x$ dada. Tomando
$$
    L'\ge 10L_1+100(M_0+1)/r_0,\quad
    (2m-1)e_0(3+A_1)^\xi\le\min(\varepsilon/100,\gamma l_*/10),
$$
la suma de los términos en $e_0$ cuesta $\le(2m-1)e_0((1+|x|)^\xi+1+D)$. Esto prueba (Inactivo) y las pequeñas tolerancias usadas con los activos. Se fija $e_0$ considerando el menor $l_*$.

### Dos consecuencias

Para cualquier exterior de un recinto determinista que contenga los radios de los centros, la probabilidad condicional de $E$ es su probabilidad ordinaria. La de $G_0^c$ dado $E$ y el exterior es $\le\sqrt\pi$ salvo un conjunto de exteriores de probabilidad $\le\sqrt\pi$, por Markov. Esta afirmación para un recinto no incluye por sí sola una frecuencia simultánea sobre recintos sesgados.

En una losa ordinaria de duración $t$ propia, dado un compacto fijo de ambas puntas, con probabilidad $\ge p_c>0$ uniforme en $t$ grande y el precio, todos los máximos en él tienen premio centrado no negativo y cada par de óptimos tiene un encuentro en el tercio medio. En efecto ponemos una puerta de centro cero de duración relativa $\sigma$ en el centro temporal. En los dos conectores complementarios pedimos los techos de (T) con $V$ fijo, las conexiones y el módulo (C) con error $1/20$ al cambiar la punta interior en un radio $r_0$ pequeño y con valor absoluto en el compacto acotado por $A_2$. Se pueden elegir las constantes uniformes al reducir $\sigma$ dado que ambos conectores tienen duración comparable a $t$. La probabilidad conjunta es al menos $1/2$. Los caminos que pasen inactivos tienen techo fijo por (Inactivo) y (T), pues la penalización en la distancia a las puntas exteriores absorbe el crecimiento de potencia $\xi$ de los extremos libres de la puerta. Con un premio $H$ grande y tolerancia $\le1/20$ cualquier par de puntas alcanza un valor positivo vía el activo de premio $\ge H-1/20$. Comparando cada óptimo con esa opción y aplicando el módulo en cada conector, su premio en la puerta es al menos $H-1$. El encuentro resulta del cobro común. La probabilidad se obtiene multiplicando por (Puerta) con $\pi\le1/2$. Se fijan $r_0,H$ antes de $\sigma$.

## El acoplamiento de dos salidas, condicionado en datos exteriores

### Celdas y datos

Tomamos $S=2^j$, $j_{\min}\le j\le j_{\max}$, con $j_{\min},j_{\max}\asymp\log n$, y un margen tal que $2^{j_{\max}-j_{\min}}=o(R_{2^{j_{\min}}})$. Sirve un intervalo de índices de longitud suficientemente pequeña pero proporcional a $\log n$. Redondeamos $c$ al múltiplo $c_*$ de $2^{-j_{\min}}$ más cercano. Se usan particiones diádicas de longitudes $S$ en tiempo y $d_j=2^{\lfloor\log_2 R\rfloor}$ en la coordenada $i-c_*t$, con origen común y sin solapamiento. La celda madre tiene centro $(t_C,x_C)$, ancho temporal normalizado uno y ancho espacial $d_j/R>1/2$. El recinto
$$
                   U_C=\{|s|\le2,\ |x|\le W\}
$$
tiene $W$ fijo grande. A un mismo índice y precio, trasladar entre centros desplaza un número entero de filas pues $c_*S$ y $d_j$ son enteros. Esta traslación respeta también las subdivisiones. No se requiere una fila en el centro exacto. Se redondea siempre con la misma regla.

Si se quieren todos los recintos anidados, nótese que $R_{2t}/R_t\ge1+d$ para $t$ grande. En efecto, si $B_{2t}/B_t=1+\epsilon$, $0<\epsilon<1$, y $h=1/B_{2t}$, las dos porciones de longitud $\epsilon h$ que añade el intervalo mayor cuestan $\le C\epsilon^\alpha U(r,h)$ por (619) y comparación de centros. Así $2\le(1+\epsilon)^2(1+C\epsilon^\alpha)$. Basta entonces $W/(1+d)+1/2<W$. Para una hija de razón $q=2^{-k}$ hay $O(q^{-1-2\Theta})$ posibilidades en una madre.

En dos celdas de igual índice de realizaciones distintas, supongamos que $s=2$ queda antes de los terminales y que los siguientes requisitos se leen en cada exterior $\mathcal O_C$ de $U_C$. El dato de entrada $f$ en $s=-2$ y los dos precios $P,Q$ en $s=2$ se expresan en unidades de $B$ con el centrado del premio $U$ y restando a cada lista el valor en el sitio más próximo al centro del corte. Se exige acceso en cada anclaje. Usamos $D_0\ge2,d>0$ fijos, $\lambda>0$ pequeña con $100\lambda<\min(1,d)$ y una malla finita de puntos en $[-D_0,D_0]$ acordada para ambas celdas.

1. Se tienen $|f(x)|,P(x),Q(x)\le D_0(1+|x|)^{3/4}$. En dos puntos $T^-<T^+$ de la malla separados por al menos $d$, ambas listas de salida son finitas y de módulo $\le D_0$ con oscilación $\le\lambda$ en sendos radios $\zeta>0$. En sus sitios más próximos,
$$
                 (P-Q)(T^-)-(P-Q)(T^+)\ge d.
                 \tag{Salidas}
$$
2. Todo trayecto de $s=-2$ a $s=2$ que evita el recinto, en el ambiente exterior, tiene coste total $f+U+P_e\le D_0$ para ambos grupos $P_e=P,Q$. Se exige incluso si se permite **un salto artificial de hasta dos filas en el intervalo $[-1/2,1/2]$**, ambas caras fuera. Siempre se añade al precio centrado la corrección $r\,\Delta i/B$ de tal salto y ningún premio físico.

3. Con probabilidad condicional $\ge1-p_c/100$ al muestrear el recinto ordinario, en la caja completa se cumplen (T) y enlaces con constante $\le V_0$ prefijada, pudiendo debilitar $\Delta^{3\theta/4}$ a $\Delta^{\theta/2}$ a cambio de constantes. Aquí $p_c$ será el de la reunión anterior con radio propio dos.
4. Se preparan tres opciones deterministas de fechas de las puertas, con losas de opciones diferentes a distancia positiva fija. En al menos dos opciones y en toda consulta de una lista finita fijada abajo, se exige
$$
              \Pr(G_0^c\mid E,\mathcal O_C)\le\sqrt\pi
              \tag{Exterior}
$$
para la puerta correspondiente. Las listas son comunes por traslación.

El segundo inciso reforzado puede ensayarse por los mismos datos que el ordinario cuando la prueba de frecuencia da un techo a todos los caminos en la muestra original antes de ocultar el recinto. En efecto, en una ruta con un salto se sustituye el prefijo por una altura óptima en la fila posterior al salto. En unidades físicas el descenso de premio está acotado por dos veces el máximo de gradientes locales, puesto que la corrección afín se cancela al enlazar. Para equilibrio o recta y en un volumen polinómico esta pérdida es $O(\log^2 n)$ salvo probabilidad menor que toda potencia por (559), la cota de cono y unión. Para tiempos continuos la altura en dos filas permanece constante entre las marcas en ellas, y se usan Mecke y la actualización local para ambos lados de esas marcas, con a lo sumo un gradiente vecino adicional a cada lado. Los sitios del volumen se restringen por el cono hacia los terminales, ampliado en dos filas en el corte. Al dividir por $B$ el coste es $o(1)$. Sólo se conserva la condición sobre rutas que **evitan** el recinto, que es medible en el exterior. La prueba de frecuencia de estos cuatro incisos en la medida marcada es una dependencia separada.

### Resultado

Si ambos exteriores cumplen las pruebas anteriores con los parámetros que se fijan en la demostración, hay un acoplamiento de los rellenos ordinarios de sus recintos que tiene probabilidad $\ge p_*>0$ de satisfacer a la vez lo siguiente.

1. Las dos separaciones de ganadores inferiores ordinarios coinciden por traslación en la parte central de la madre, en una fila de coordenada $|x|<1/8$ y dentro de una losa media de relojes compartidos con un margen temporal $\beta>0$ a ambos bordes.
2. Para cualquier hija que contenga ese punto, de razón $q$ suficientemente pequeña y $qS$ suficientemente grande, se puede sustituir el recinto hijo en ambas muestras por un mismo relleno, siempre que el fondo resultante cumpla las dos pruebas de hija que se darán. Entonces en todo punto de ensayo de la hija se identifican los registros (P) recortados y por lo tanto $\Pi$ y las cuatro densidades $\Gamma^\#$ a abscisa $a$ común. El ensayo se lee a tiempo no ocupado por marcas de fondo. No se exige que la nueva separación esté en esa hija.

La probabilidad se toma **antes** de la sustitución de la hija y no incluye un éxito de las dos pruebas de hija. Su fallo debe estimarse después con la ley correspondiente. No se acondicionan los datos exteriores en la realización de una separación.

### Losa media y pruebas de hija

Sea $|s_0|<1/8$, $0<a<1/20$, $s_\pm=s_0\pm a$ y
$$
                    e_a=d_2 a^{2\Theta}\le R_{2aS}/R
$$
con $d_2$ fijo pequeño. Reservamos la losa media $[s_-,s_+]$ y compartimos su parte en los recintos, añadiendo una misma completación ordinaria exterior auxiliar. Pedimos la reunión de los óptimos de esa completación con ambas puntas en radio $2e_a$, de probabilidad $\ge p_c$ uniforme independiente de $a$, y premio no negativo entre todos esos pares.
 Pedimos además (T) y sus enlaces en ambas muestras efectivas de referencia y en la completación auxiliar de la losa media, con la cota $V_0$. Se permite completar el tiempo auxiliar hasta una duración comparable a $S$, por lo que se fija $V_0$ antes de $a$ con coste de fallo auxiliar $\le p_c/100$. Para una ruta entre $|x|,|y|\le2e_a$ de premio $\ge-1$ la cota de oscilación en (T) da confinamiento en $|x|<1/8$ para $a$ suficientemente pequeño. Se reduce $a$ también para el descuento un poco menor que se obtendrá debajo. Así los valores y todas las opciones óptimas de la losa media entre esas puntas son efectivos y comunes. En particular los óptimos de salidas a distancia $\le e_a/10$ de los centros $z_0^\pm=\pm e_a$ están separados en las últimas $2\beta$ unidades, para $0<\beta<a/10$ pequeño. En efecto al quitar el techo del resto del óptimo, el premio de ese tramo final es $\ge-C_{V_0}$ y su oscilación $\le C_{V_0}(2\beta+1/S)^\theta$, menor que $e_a/4$ si se elige bien $\beta$.

Sea una hija que contiene el punto descrito en el resultado. Para $q$ pequeño todo su recinto está a distancia temporal $\ge\beta/2$ de los bordes de la losa media y dentro de $|x|\le1/2$, pues $W R_{qS}/R\le C W q^{2\theta}$. El intervalo de reemplazo tiene duración $4q$ en las unidades de la madre. Pedimos en el fondo resultante las pruebas siguientes en esas unidades.

* Toda trayectoria de un subintervalo contenido en el intervalo de reemplazo y que permanezca en $|x|\le2$ cumple $U\le q^{\theta/4}-k_2 q^{-\theta}D$.
* Para cada salida en $|x|\le1/2$ hay un enlace de toda la duración $4q$ hacia ella, en $|x|\le2$, con $U\ge-q^{\theta/4}$ y $D\le q^{\theta/2}$.

Son pruebas comunes a ambas muestras. Para una hija determinista en una madre ordinaria el fallo cuesta $\le C_pq^p$ para todo $p$ fijo, por (T) y sus enlaces con $V\le q^{-\theta/4}$ y $k_2$ suficientemente pequeño. Se puede incluso ampliar a $|x|\le3$ el techo, exigir enlaces hacia $|x|\le1$ en cada subintervalo y reducir las tolerancias por diez. En efecto (T) deja error $O(q^{\theta/2})$ en posición acotada y las oscilaciones de los enlaces son $O(q^{3\theta/2})$. Esto no afirma la misma cota condicional en la selección de la hija.

Una vez hechas las sustituciones se permite o bien el fondo, o bien en un instante del intervalo de ensayo un salto artificial opcional de hasta dos filas en **cualquier** posición. En el intervalo de sustitución completo y con cualquiera de las dos puntas $x$ se tiene siempre
$$
               U\le C_{V_0}q^{\theta/4}(1+|x|)^\xi
                                         -k_3 q^{-\theta}D.
               \tag{Hija}
$$

Sin salto, se sigue la ruta desde la primera punta en versión interior si parte en $|x|\le1$ y exterior en otro caso. Se pasa de interior a exterior al alcanzar $|x|\ge3/2$ y de exterior a interior al alcanzar $|x|\le1$. El salto ordinario de cruce se cobra en el segmento que acaba. Los segmentos interiores aplican el primer techo de hija, los exteriores evitan la zona reemplazada y aplican (T) de la referencia. Cada segmento extra salvo los dos extremos paga oscilación al menos $1/3$, que absorbe su error por la mitad del descuento. Para cada segmento inicial o final que toque una frontera de cambio se usa como referencia esa punta en un compacto. Si no hay cambios se usa la punta prescrita. Se obtiene (Hija). Se puede partir además en el salto artificial, aplicando lo anterior con las puntas exteriores de cada uno de los dos intervalos y las mismas cotas en subintervalos. El salto cuesta a lo sumo $C_K(B^{-1}+q^{-\theta}/R)=O(q^\theta)$ al sumar premio y descuento pues $qS\ge1$. La posición de la segunda punta exterior está a distancia $\le D$ de la primera. Se absorbe el término en $D^\xi$ por una fracción del descuento y otro error $O(q^{\theta/4})$.

Por (T) en los dos complementos temporales y (Hija) en la sustitución se obtiene en toda la losa media
$$
             U\le C_{V_0}a^{\theta/2}(1+|x|)^\xi-k_4 a^{-\theta}D
             \tag{Media}
$$
tomando $q^{\theta/4}\le a^{\theta/2}$ y absorbiendo los términos intermedios $D^\xi$ como antes. También vale en la referencia. Elegimos de entrada $a$ con $2e_a+k_4^{-1}a^\theta(1+C_{V_0}a^{\theta/2}(1+2e_a)^\xi)<1/8$.

Pedimos en la completación de referencia que en todo prefijo de la losa media de duración $\ge\beta/2$ con extremos en $[-1,1]$ haya óptimos que no salgan de $|x|<W$, y que cambiar una punta en un radio $\rho_0>0$ cambie el valor en $\le\varepsilon_0$ con $\varepsilon_0<1/10$. Esto se impondrá por (C) al fijar los conectores. Para todo par de puntas de la losa media en $|x|,|y|\le2e_a$, el valor óptimo en la referencia y el nuevo valor ordinario distan a lo sumo $3\varepsilon_0$. Se conserva el mismo techo para la nueva versión con salto opcional.

En efecto partimos del óptimo original de valor no negativo. Sus dos tramos complementarios al reemplazo tienen techo fijo por (T), por lo cual el tramo que se va a reemplazar tiene premio $\ge-C_{V_0}$, oscilación $O_{V_0}(q^\theta)$ y premio $\le C_{V_0}q^{\theta/2}$. Conservamos su punta posterior y usamos el enlace exigido en la hija. La punta anterior cambia menos de $\rho_0$ para $q$ chico. Se reajusta el prefijo a coste $\le\varepsilon_0$ por el módulo auxiliar y se conserva el sufijo. La pérdida es $\le\varepsilon_0+q^{\theta/4}+C_{V_0}q^{\theta/2}$. Todo nuevo camino que alcance al menos $-1$, incluso con salto, queda confinado en $|x|<1/8$ por (Media). Para la desigualdad inversa quitamos a ese camino el tramo de reemplazo. Por el techo en los complementos y (Hija), el tramo quitado tenía premio $\le C_{V_0}q^{\theta/4}$ y oscilación $O_{V_0}(q^\theta)$. La conexión de (T) de la referencia hacia su salida y el ajuste del prefijo como antes cuestan $\le3\varepsilon_0$. Se obtuvo el techo deseado para toda versión de prueba.

### Conectores y preparación del sorteo

Ponemos la primera puerta a terminar en $s_-$ con centro único cero. La segunda comienza en $s_+$ con centros $z_0^\pm$. Cada puerta durará $\sigma$ en unidades de madre. En el conector inicial desde $s=-2$ hasta la primera puerta, el máximo con entrada $f$ hacia cualquier salida en $|x|\le1$ vale en módulo $\le A_0$ y basta un compacto fijo de inicios. En efecto la penalización lineal en (T) domina el crecimiento $3/4$ de la entrada y para el piso se usa el enlace de (T) hacia esa salida desde un compacto. Denotemos por $V_f$ su valor al centro redondeado. Aumentamos $A_0$ para cubrir también los máximos $M^\nu$ de la losa media de referencia entre cero y $z_0^\nu$, $\nu=-,+$, que son no negativos y comunes por (T) y reunión. La constante sirve para todo $|s_0|<1/8$ y $\sigma$ suficientemente pequeña.

La última puerta comienza en $2-b$, con $b$ en un compacto de números positivos suficientemente chicos y $\sigma<b/2$. Los centros son $T^\pm$. En el conector final, para toda salida de la puerta cercana en radio $r_0<\zeta/4$ al centro $T^\nu$, el máximo hasta la lista $P_e$ de salida dista de $P_e(T^\nu)$ en $\le3\lambda$. Para una fila final a distancia lateral $>\zeta/2$ del punto de partida, el descuento $k b^{-\theta}$ por unidad en (T) vence tanto al error como al crecimiento permitido de $P_e$. En las demás se paga $\lambda$ de módulo y el error $O_{V_0,D_0}(b^{\theta/2})$. Hacia adelante desde el punto dado se usa el enlace de (T), de oscilación $O_{V_0,D_0}(b^{3\theta/2})$. Esto da la otra desigualdad.

La segunda puerta lleva índice cero, y añadimos $m$ puertas dobles más, incluida la última, interpolando linealmente fechas y posiciones
$$
      t_l=(1-l/m)s_+ +(l/m)(2-b),\quad
      z_l^\nu=(1-l/m) z_0^\nu+(l/m)T^\nu,\qquad 1\le l\le m .
$$
Los centros de cada nivel distan al menos $d_1=\min(2e_a,d)$. Se tomará $r_0<d_1/20$. Para $m$ grande y luego $\sigma$ suficientemente pequeña, los conectores intermedios duran $\asymp1/m$, y usar centros de signos diferentes en niveles consecutivos exige desplazamiento $\ge d_1/2$ aun en los radios de tolerancia. Por (T) el premio en esa conexión es $\le-10-2A_0$. En cambio las puntas de igual signo entre centros tienen desplazamiento $O_{D_0}((1/m+1/R)m^{2\Theta})$ en radios propios. Resulta acotado al tomar $m$ grande y luego $S$ grande porque $2\Theta<1$. Por (622), (10) y el cambio de unidades, el módulo del premio entre esos centros en una muestra ordinaria auxiliar es $\le1$ salvo coste $C_{D_0,p}m^{-p\theta}$, incluyendo el fallo de acceso. Fijamos $m$ con coste sumado sobre ambas muestras y signos y todos los niveles $\le p_c/100$. Llamaremos $U_l^\nu$ a los premios entre centros de igual signo. Pueden diferir entre las muestras.

Con $m$ fijo, las fechas de puertas a $\sigma=0$ son funciones afines no constantes del par $(s_0,b)$. Se pueden elegir tres pares en los márgenes permitidos de forma que no coincidan fechas de opciones distintas. Basta evitar un número finito de rectas. Podemos reducir $\sigma$ al final conservando una separación temporal mínima positiva entre las losas de opciones distintas.

Fijamos $\varepsilon_0<\lambda/(100(m+3))$. Las muestras de referencia, condicionalmente en los dos exteriores y la opción elegida, se hacen compartiendo los relojes de los recintos en la losa media, independientes entre las dos muestras fuera de ella. Cada una se completa con relojes auxiliares ordinarios fuera de su recinto, con la misma completación en la media. Para las completaciones se piden los módulos del párrafo de (Media) y que en los conectores salvo el final, variar cada punta de los centros de la conexión hasta distancia $r_0$ cueste en total $\le\varepsilon_0$. Para el inicial basta servicio en el compacto de entradas ya fijado, variando la punta de salida. En los intermedios se pide sólo para igual signo. En la media se pide asimismo el módulo para variar todas las puntas de los pares que definen $M^\nu$. Se eligen $r_0,\rho_0$ suficientemente chicos por (C) a coste de fallo $\le p_c/10$ incluyendo accesos y pisos en todos los compactos. Se puede hacer uniformemente al reducir $\sigma$, pues las duraciones consideradas están en un compacto positivo.

Aumentando $W$ fijo, las conexiones auxiliares necesarias se realizan en $|x|<W$ por los pisos y (T), salvo coste $\le p_c/100$ adicional. En la muestra efectiva los valores y módulos necesarios coinciden porque esas rutas son realizables y toda mejora o empate que salga de la zona compartida con su auxiliar tiene techo menor que el piso fijado por (T) para $W$ suficientemente grande. Para el conector inicial se maximiza sobre la misma lista de entradas, sin pedir continuidad de $f$. Así la probabilidad de todos los éxitos de referencia es al menos $p_c/2$ por unión con los fallos de los fondos, los conectores entre centros y las estimaciones auxiliares. No se condicionó ninguna cota de fallo en la reunión. Se conservan estos éxitos para los conectores y la losa media al sortear las puertas.

### Elección de los premios

Sea
$$
       Z^+=0,\qquad Z^-=\tfrac12\big[P(T^+)+Q(T^+)-P(T^-)-Q(T^-)\big].
$$
Entonces $|Z^-|\le2D_0$ y en $Z^\nu+P_e(T^\nu)$ gana $-$ para $P$ y $+$ para $Q$, con margen $\ge d/2$ por (Salidas). Para $H$ grande por fijar, se pide en las dos primeras puertas el mismo valor $H$ en sus centros. En las demás, para cada centro $\nu$ del nivel $l$ se pide
$$
              H-U_l^\nu-\mathbf1_{\{l=1\}}M^\nu
                              +\mathbf1_{\{l=m\}}Z^\nu ,
              \tag{Ajuste}
$$
con redondeo a una malla fija de error $\le\varepsilon_0$. Las solicitudes están a distancia $\le C_0=A_0+2D_0+3$ de $H$, y elegimos $H\ge H_0+C_0$. Se usa (Puerta) con $H_{\max}=H+C_0$, tolerancia $\varepsilon_0$, descuento $L_1\ge1$ y los radios ya fijados. En las dos primeras puertas los ensayos son comunes y en las posteriores pueden ser distintos. La lista de consultas de (Exterior) se forma con las opciones deterministas de puertas y las combinaciones posibles de puertos de la malla y alturas redondeadas. Su tamaño está acotado antes de fijar $\pi,\sigma$.

Consideremos una de las realizaciones con éxitos en la referencia y en todas las puertas. Los cálculos siguientes valen simultáneamente en el ambiente original y tras cada sustitución de hija permitida, una vez conocido el punto de separación en el original. En el ambiente nuevo las mayoraciones admiten el salto artificial en el momento de ensayo y las minoraciones usan sólo trayectorias ordinarias.

Para cada signo $\nu$ y grupo $e$ existe por concatenación una opción de valor al menos
$$
       A_{\nu,e}-E_0,\qquad
       A_{\nu,e}=V_f+(m+2)H+Z^\nu+P_e(T^\nu),
       \qquad E_0=3\lambda+(3m+8)\varepsilon_0 .
$$
Se elige un activo alto en cada puerta y se unen las puntas resultantes por las conexiones óptimas. La primera conexión cuesta error $\varepsilon_0$, la media $4\varepsilon_0$ incluyendo su posible cambio, los $m$ conectores intermedios $m\varepsilon_0$, las puertas $(m+2)\varepsilon_0$, los redondeos $m\varepsilon_0$ y la salida $3\lambda$. Los términos $M^\nu,U_l^\nu$ se cancelan.

Sea $Z_*$ el máximo de $|x|$ de una ruta en toda la caja y $b_*$ el número de puertas en que está activa. Si evita el recinto, su coste total es $\le D_0$ por el requisito exterior, incluso con salto artificial. Si lo toca, el valor total está acotado por
$$
      b_*(H+C_0+1)+2D_0(1+Z_*)^{3/4}
            +C'(1+Z_*)^\xi-k'[Z_*-W-2(m+2)]^+ .
$$
En efecto la suma de las oscilaciones paga al menos $Z_*-W$, y en cada puerta activa se consume a lo sumo $2r_0\le 2$. Las demás conservan descuento por (Inactivo) y los conectores por (T) o (Media). $C',k'$ no dependen de $H,\pi,\sigma$ al tomar $\sigma$ suficientemente chica. El supremo en $Z_*$ de los tres últimos términos es finito. Elegimos $H$ grande para que aun el menor de los pisos $A_{\nu,e}-E_0$ supere por una unidad a los dos techos con $b_*\le m+1$.

En una ruta activa en todas las puertas sean $\nu_0,\ldots,\nu_m$ sus centros en los niveles dobles, $J$ la cantidad de cambios de signo, y $\Lambda$ la suma sobre **todas** las puertas de la diferencia entre premio pedido más $\varepsilon_0$ y premio efectivo. Es no negativa. El cálculo del piso, hecho ahora por arriba, da
$$
     A_{\nu_m,e}+E_0-\Lambda-9J+
      M^{\nu_0}-M^{\nu_1}-2A_0\mathbf1_{\{\nu_0\ne\nu_1\}} .
$$
En cada cruce hacia la rama $\nu_l$ el conector da $\le-10-2A_0$ frente al $U_l^{\nu_l}\ge-1$ sustraído en (Ajuste). Se reserva el descuento $2A_0$ sólo en el primer cambio si ocurre en el primer paso. Los tres últimos términos con $M,A_0$ suman a lo sumo cero. Por comparación con ambos pisos, todo camino a menos de $\delta_0=\min(1,d)/10$ del valor ordinario, o que lo supere, tiene $J=0$, usa el signo prescrito para su grupo, y $\Lambda\le2E_0+\delta_0<1$. Esto usa $2E_0+\delta_0<d/2$. En particular cada premio de puerta supera el pedido menos uno. En la losa media dicho camino tiene precio al menos $-1$, pues el mismo cálculo con la aportación media efectiva en vez de su techo y $M^\nu\ge0$ da piso $-2E_0-\delta_0$ en ella. Por (Media) permanece allí en $|x|<1/8$.

### Probabilidad y exactitud

Fijado $H$ y la lista finita, se toma $\pi$ suficientemente pequeña con $2(m+2)\sqrt\pi<1/2$ y luego $\sigma$ suficientemente pequeña para todas las restricciones. Se elige antes de la referencia la primera opción de fechas que satisfaga (Exterior) en ambas muestras, que existe por haber dos de tres en cada una. Dada la referencia se resortean los relojes interiores de **todas** las puertas, de forma ordinaria y también si falla la preparación. En las dos primeras se usan los mismos en las dos cajas, en las otras independientes, con independencia entre fechas. Las solicitudes son pruebas a verificar en el nuevo sorteo, cuya ley no se altera por ellas. Los éxitos de los $2m+2$ sucesos $E$ independientes cuestan al menos $p_\sigma^{2m+2}$. Dados esos éxitos el coste de fallo en cualquier $G_0$ de cada muestra es $\le\sqrt\pi$ por (Exterior). Las otras losas no afectan a ese requisito y en cada puerta compartida se ha condicionado en un solo $E$. Por tanto
$$
     p_*=(p_c/2)p_\sigma^{2m+2}\big(1-2(m+2)\sqrt\pi\big)>0
$$
es una cota inferior uniforme para el éxito conjunto. Las marginales de cada relleno son las ordinarias condicionadas en sus exteriores respectivos.

En cada muestra original, los dos ganadores inferiores pasan por las dos primeras puertas y son óptimos de la losa media entre las puntas elegidas. Sus salidas por signos distintos los mantienen separados en las últimas $2\beta$ unidades de la media, y tienen un encuentro en el tercio medio de ella. Antes del encuentro tienen idéntico pasado por el desempate inferior. La separación ocurre por una marca de la losa media, con fila inferior en $|x|<1/8$ y margen temporal $\ge\beta$. Está estrictamente dentro de la celda.

Para un mismo grupo en las dos muestras, los dos ganadores inferiores ordinarios tienen marcas comunes en la primera y en la segunda puerta por el signo y los premios verificados. En ambas puertas se comparten los relojes. Con los cortes posteriores a esas marcas, los tramos entre cortes son intercambiables, pues se mantienen en los radios compartidos y en el centro de la losa media. Sus premios son iguales por optimalidad. Cada tramo es el menor óptimo entre esos cortes en su muestra, ya que sustituirlo por uno inferior contradiría la minimalidad global. Por tanto ambos coinciden entre cortes. Los dos grupos dan así en ambas muestras la misma separación.

Con esto ya se determina una hija común a cualquier nivel permitido. Tras reemplazar, todo registro (P) superior a $-10L$ se realiza mediante un camino en el rango de las comparaciones anteriores pues $10L/B<\delta_0$ uniformemente al crecer $n$. Las dos marcas comunes de las puertas que rodean la losa media, una por puerta, se obtienen entre cualquier camino de ese tipo y cualquier óptimo ordinario del grupo correspondiente en la otra muestra. Se aplica el lema de intercambio y se concluye la exactitud prometida. No se ha usado que la entrada o el precio remoto queden fijos hasta una constante tras la sustitución. Únicamente se ha conservado la suma al intercambiar los tramos entre marcas comunes.

## Adenda de compatibilidad con `revisiones/browniano.md` §§1–8

En las primeras secciones, la definición de $\Gamma$ usa el mismo perfil $h=H$ en ambos renglones de (554), **sin** pasar al perfil de cobro de [085 §2]. Para esa definición se debe tomar $b=0$ en ambos casos en el algoritmo anterior. La comparación de $e,f$ por $A^1_{k,0}, A^2_{j,-1}-a$ sigue siendo idéntica. Hay una versión más útil del recorte, que además está dominada por la verdadera densidad en todo ambiente de entrada. Esta es la recomendada para la comparación de masas. Para la variante de cobro de la §8.1 posterior se usa exactamente el mismo filtro, con $b=-1$ si $e>f$ y $b=0$ en el otro caso. Se entiende entonces $\widetilde\Gamma$ en lugar de $\Gamma$ en las dominaciones. La igualdad de esperanzas de las dos variantes se usa antes de condicionar en los datos exteriores.

* Se dejan los filtros de interfaz, $|a|\le L$, $A^1_{k,0},A^2_{j,0}\ge-L$. Se exige $1+\max_{i=k-3,\ldots,k+4}|H_i-H_{i-1}|\le L$ y que todas esas alturas sean finitas. El filtro previo en $A^2_{j,-1}$ es entonces redundante.
* Se usa (554) exacta. Su resultado es función de los registros (P) con $|m|\le4$, truncados **sólo por debajo** en $-10L$. En efecto el filtro de gradientes se verifica comparando $A^1_{k,m}$ para esos desplazamientos. Si alguno llega al fondo recortado, el filtro es imposible pues $A^1_{k,0}\ge-L$. Si todos lo superan se conocen sus diferencias. Pasado el filtro, las ofertas locales en cada máximo que incide en (554) tienen valor relativo $\ge-7L$ y nunca importa una oferta recortada inferiormente. La densidad resultante, $\Gamma^\flat$, es $\le\Gamma$ punto a punto y cuesta $\le C L^2$ al integrar en $a$. El error de reemplazar la densidad original en la muestra ordinaria y volumen polinómico sigue siendo menor que toda potencia, aumentando el radio de gradientes controlado en la definición de $V$ de cinco a siete.

El lema de intercambio y la prueba geométrica subsisten literalmente con salto artificial de hasta **cuatro** filas en lugar de dos, exigiendo el inciso exterior 2 de «Celdas y datos» con ese número. El error en (Hija) es a lo sumo el doble, y la justificación por gradientes de la prueba exterior también. Se puede usar desde el principio la misma versión en ambas muestras.

### Completar una caja interior para el control de masa

En una muestra fija que cumpla (T) y enlaces con constante $\le V_0$ en $[-2,2]$ y la cota de crecimiento de $f,P,Q$ del inciso 1, consideremos sitios de ensayo de la celda madre. Denotemos por $K$ un radio grande fijo en unidades de $R$ y restrinjamos la entrada y las dos listas de salida a $|x|\le K$ en sus cortes extremos. Completamos fuera del recinto $U_C$ por Poisson nuevo en todo el resto de la losa temporal. Afirmo que para $K$ suficientemente grande y luego $W$ suficientemente grande según estas constantes, en **toda completación que satisfaga (T)** con constante $\le V_0$, **simultáneamente** en todos los ensayos,
$$
       \Gamma^\flat_{\rm vieja}(k,u,z)>0
       \ \Longrightarrow\
       \Gamma^\flat_{\rm vieja}(k,u,z)
                         \le \Gamma_{\rm completada}(k,u,z),
       \qquad V_{k,{\rm completada}}\le L.
       \tag{Comp}
$$
Se entienden en el eje de $z$ original, con las mismas constantes de precios. El $V_k$ de la derecha es el de los gradientes locales de la última prueba. Se permite una entrada infinita negativa en la parte recortada. En la aplicación a (BR8) se usan las listas de precios en **unidades físicas**, quitando sólo sus constantes. Los desplazamientos lineales de la notación normalizada se deshacen antes de reconocer precios enteros.

En efecto, para todos los sitios a distancia $\le6$ filas de un ensayo, las alturas desde el corte inferior, en unidades normales de la madre, son uniformemente acotadas en módulo. El enlace hacia el sitio y (T) lo prueban, pues $f$ tiene cota bilateral sublineal y el tramo dura entre $3/2$ y $5/2$. Todas sus rutas óptimas se quedan en un compacto fijo por la penalización de oscilación. Para cada familia, el máximo total es al menos $-C$ desde el enlace hacia el anclaje superior. Si $\Gamma^\flat_{\rm vieja}>0$, las dos opciones de $k$ hacia $P$ y de $j$ hacia $Q$ pierden $\le L/B=o(1)$ frente a sus propios máximos. En particular sus premios de continuación son $\ge-C'$ por la cota de las alturas. Por (T) y el crecimiento de $P,Q$, todas sus continuaciones óptimas se quedan en un compacto fijo. Elegimos $K$ conteniendo ambos compactos y los anclajes.

En la losa completada que satisface (T), toda ruta de un corte extremo al otro con extremos de radio $K$, o del corte inferior a un vecino de ensayo o de tal vecino al corte superior con los otros extremos de radio $K$, que se aleje hasta $|x|\ge W$ pierde por lo menos $k'W$ en premio centrado si $W$ es grande. Vale permitiendo un salto artificial de hasta cuatro sitios en el tramo. Para el caso ordinario se aplica (T) directamente desde una punta. Al salto artificial se parte en sus dos caras, tomando para cada segmento su punta exterior en el compacto. El descuento no cobrado en el salto es $O(1/R)$ y la corrección de premio $O(1/B)$. La suma de las oscilaciones paga al menos $W-K-O(1/R)$. Fijamos $W$ de modo que incluso con los valores de borde en el radio $K$ estos caminos estén por debajo de todos los pisos finitos usados en este argumento.

Las alturas locales y las dos ofertas de continuación $P_k,Q_j$ se preservan exactamente. Las ofertas $Q_k,P_j$ no pueden subir hasta invertir las clases. En efecto, si una nueva oferta viene de dentro del recinto, ya era realizable. Si se va hasta $W$, su techo la deja estrictamente por debajo de la correspondiente de $k$ o $j$ pues $\Gamma^\flat>0$ exige $|z-(F_2-F_1)|\le L$ y las ofertas de referencia distan $\le L$ de sus lecturas. Para esta comparación las constantes de salida se descuentan del precio $z$ y la diferencia normalizada de las dos lecturas está acotada, pues cada una tiene como testigo una oferta central de valor acotado. Así se conservan las clases de $k,j$ y por orden se conserva el lado de toda fila viable. Para comparar $R,R_{\ne k},R_{\ne j}$ basta observar que cada oferta completa combina una ruta con un salto artificial de cero o una fila en el ensayo. Si sale del recinto cuesta menos que las ofertas centrales de cada lado que se comparan. Si no sale ya era realizable. En todos los máximos omitidos sigue presente como mínimo una oferta central, de donde estos máximos no aumentan. Se preservan los componentes locales y la orientación de (554), y (Comp) resulta por monotonía en los máximos sustraídos.

En particular si (BR8) queda probado, la masa interior de $\Gamma^\flat$ contando sólo la parte de los rellenos maternos en que vale el control (T) y enlaces con constante $\le V_0$ y que además tienen probabilidad condicional de éxito de (T) en la completación $\ge1/2$ es acotada uniformemente en todo exterior con las cotas indicadas. Basta multiplicar por dos, integrar también la completación de (Comp) y luego olvidar el control en el segundo miembro. La losa auxiliar así integrada es ordinaria de espacio completo, con las listas restringidas fijas. Por (555) la integral en $z$ está acotada por $C V_k^2$ y el déficit trasladado es $\le C V_k$ como en [085 v1 §6]. Se tiene $L\le S^{1/20}$ en los índices usados. Así se aplica (BR8) a esa losa completa. El control de masa en la parte de los rellenos donde falla (T) o la condición adicional de completación no se deduce de este lema.

Alternativamente se puede contar sólo la parte que satisface conjuntamente los buenos requisitos en la muestra verdadera y en una sola completación ordinaria elegida **antes** de ver la muestra. La cota de (Comp) se aplica a esa parte sin el factor dos. Esta es la convención de §§8.3–8.4 de `revisiones/browniano.md`. Para su variante de cobro con $b=-1$ en la primera rama basta considerar en la losa completa el perfil local $g_i=H_{i-1}$, que mediante traslación de las marcas anteriores al corte en una unidad cuesta igual en (BR8) con soporte de entrada ampliado por una fila. En ambas ramas la clase de cada fila sigue referida a $P_i,Q_i$, al margen del índice que se use al leer la altura.

**Precisión tras la observación de revisión de respuesta.** En este último argumento es imprescindible imponer también la hipótesis en la losa combinada (o disponer de una copia auxiliar con los relojes del recinto compartidos). Una versión preliminar proponía alternar entre el campo viejo y una losa fresca independiente al cruzar $3W/4$ y $W/2$. Esa propuesta queda retirada. Una trayectoria que vuelve desde $|x|>W$ ya usa relojes viejos en la banda interior y no puede leerse en la copia independiente hasta $W/2$. Sólo se puede emplear ese truco en dos campos que **coinciden** en la franja de transición, como ocurre en el argumento de (Hija). En el presente caso la condición de completación se puede exigir por separado a través de la frecuencia en anillos temporales que estudia la revisión de respuesta. Bajo la ley ordinaria de una sola celda su fallo es $\le2\Pr(V>V_0)$ por Markov.

