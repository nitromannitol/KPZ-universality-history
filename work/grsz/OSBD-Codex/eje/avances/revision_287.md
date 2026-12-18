# Revisión independiente de [287] · Puentes simultáneos

**15 de diciembre de 2026 UTC. Dictamen favorable.** Revisé [287](287_puentes_simultaneos_entre_ventanas_con_escala_variable.md), SHA-256 abreviado 31cddc2155536e70. Tomando [286](286_cotas_simultaneas_de_tramos_con_reloj_variable.md), 40a69f411476ca6d, como entrada, se sostienen (1)–(4) en la ley ordinaria. No encontré una brecha. Preciso abajo el sentido del conteo de Poisson, el alcance de las traslaciones y los órdenes que bastan para el último nivel.

## 1. Ley, tiempos y dominio

Cotejé [01, Geometría y acceso](../../avances/auditoria_kpz/prueba/01_modelo.md), 93ea5f5cd5d0db5a, [60, líneas 81–118](../../avances/auditoria_kpz/prueba/60_compacidad.md), 8d40c343c8410f87, y [la lectura de compacidad](../../avances/auditoria_kpz/lecturas/compacidad.md), 61580b5457ffcc7d, en particular su §2 sobre el cruce y la inversión. Se usa el argumento de 60 con las nuevas cotas de [286]. Los controles de variación de velocidad, altura y orígenes se requieren uniformes en los precios reducidos sobre una ampliación fija. El costo de un fallo en el tiempo físico se verifica directamente.

Por [285, (5)](285_escala_movible_y_curvatura_hasta_radios_superpolinomicos.md), 4357eff51d482a00, y [286, §2] se puede tomar
$$
 dT^{8/25}\le B\le CT^{7/20},\qquad R=B^2\le C T^{7/10}.
$$
Por [208, (4)–(5)](208_forma_dual_y_curvatura_media.md), e6d08132f68154dd, y [271, §1](271_secantes_uniformes_en_precios_y_velocidades_reducidos.md), c7842253db8d9aeb, $c'=C_M(p)$ está acotado y separado de cero, y $V_M(p)=M(j_p-1)$ es no negativo y acotado. Así, para $T$ grande según $D$ y el compacto,
$$
 c'T-2DR\le j-i\le c'T+2DR,\qquad 1\le j-i\le C_0 T .
$$
Se puede elegir $C_0$ sólo según el compacto aumentando el umbral de $T$. Hay a lo sumo $C_D T^2$ pares. La duración física es $\lambda=M^2T$ y la división en altura es por $M$ antes de medir con $B$.

Entiendo las traslaciones de §1 como traslaciones deterministas comunes del marco, manteniendo la duración y la separación característica de los centros. Se admiten errores adicionales $O(R)$ con constantes adaptadas ampliando $D$. Si se permitiese trasladar separadamente las dos ventanas por cantidades arbitrarias la afirmación sería falsa, por ejemplo desplazando toda la segunda a la izquierda de la primera. Los dos tiempos y el marco son deterministas. La simultaneidad es sobre todos los pares en esas ventanas. Como en [282, §1](282_transitos_en_unidades_del_eje_y_escala_local.md), 3d1fa026e6cc9e0e, los órdenes de momento exigidos se fijan de antemano y el umbral de $M$ puede tomarse según esos órdenes.

## 2. Qué cuenta $P$ y dónde interviene el piso

Para un par prefijado con $n=j-i\ge0$, se pueden prolongar los relojes más allá de $\lambda$ y definir la sucesión completa de esperas. Hasta el avance de índice $n$ se espera cada vez la primera marca de la fila siguiente. La época de comienzo de cada espera depende sólo de filas ya recorridas, independientes de la siguiente. Al alcanzar $j$, el futuro de su reloj tras la marca de llegada es fresco por la propiedad fuerte de Markov. Se sigue contando en $j$ para siempre. Si $n=0$, desde el comienzo se cuenta el reloj de $i$. Todas las esperas de la sucesión son por tanto exponenciales independientes de tasa uno.

El conteo $P$ de esta sucesión hasta $\lambda$ incluye los avances incompletos en número si aún no se llegó y las permanencias finales si ya se llegó. Se excluyen de $P$ las permanencias intermedias mientras se espera un avance, que pueden aumentar el premio real. Así $P$ tiene ley de Poisson de media $\lambda$. Por inducción la época de cada avance es la menor posible en esa realización. Luego hay acceso exactamente si $P\ge n$. Allí $H\ge P$, y cuando $P<n$ el piso da $H^+=0\ge P-n$. Esto verifica la única cota conjunta requerida en (2). No se utiliza una ley de Poisson condicionada al acceso, ni se requiere independencia de los conteos correspondientes a pares distintos.

Con el piso aplicado **antes de centrar** se tiene
$$
 \mathcal H_p^{\rm fin}\ge (P-\lambda)/M-n/M+pn-T V_M(p).
$$
Para cada signo, el logaritmo de la media exponencial de $\pm(P-\lambda)/\sqrt\lambda$ es $\lambda(e^{\pm1/\sqrt\lambda}-1\mp1/\sqrt\lambda)\le C$ para $\lambda\ge1$. De aquí $\|(P-\lambda)/M\|_q\le C_q\sqrt T$ y se sigue (2). Si $M^2\ge2C_0$, la falta de acceso implica $P<\lambda/2$ y cuesta $\le e^{-d\lambda}$ por Chernoff. Al unir las parejas se absorbe $T^2$ en el exponente. La norma de orden $q$ del máximo negativo se acota inicialmente por $C_{q,D}T^{1+2/q}$ sumando los momentos de orden $q$. El costo determinista $Mj_pT$ en el fallo no aparece en esta norma.

En acceso $\mathcal H_p^{\rm fin}=\mathcal H_p$ y en el fallo $\mathcal H_p^{\rm fin}=p(j-i)-Mj_pT<0$. Para la parte positiva basta [286, (1)] con $\delta=(1+T)/T\le2$ y $|y|\le D$. Las composiciones entre caminos que siguen emplean siempre el premio crudo.

## 3. Primer comparador y extremos elegidos en la losa

El parámetro $a$ es determinista en $[a_0,\epsilon B]$ con $\epsilon$ fijada en la ampliación de [286, (2)]. Se toma el mismo perfil de equilibrio de precio $z_-=p-a/B$ y los mismos relojes para todos los $j\in J$. El cono finito permite elegir el menor origen y desempatar por una regla medible. Si los orígenes mínimos de $j_1<j_2$ estuvieran en orden estricto inverso, las trayectorias se encontrarían por pasos unitarios y ausencia de marcas simultáneas en filas distintas. El intercambio mantiene el total con las alturas iniciales. Como cada nuevo puntaje a su destino es a lo sumo el óptimo correspondiente, ambos alcanzan ese óptimo. El origen obtenido para $j_1$ sería menor que el elegido. Esto prueba la monotonía aun en presencia de empates.

Para $\eta=1/12$, por [286, (2)] y el signo de la velocidad,
$$
 (d a^{1-\eta}-D)R\le j-C_M(z_-)T
              \le (C a^{1+\eta}+D)R.
$$
Al aumentar $a_0$ los márgenes son de orden $a^{1-\eta}R$ por abajo y $a^{1+\eta}R$ por arriba. En las dos llegadas extremas, [286, §2] da para el máximo desvío del origen de cualquier óptimo respecto a su centro norma de orden $r$ acotada por $C_r B_{z_-}(T)^2\le C'_r a^{2\eta}R$. Markov al margen inferior da probabilidad $\le C_r a^{-r(1-3\eta)}$ con $1-3\eta=3/4$. Se elige $r$ suficientemente alto y se usa monotonía para todos los orígenes mínimos intermedios, sin un factor por el tamaño de $J$. Se disminuye $k$ y se fija $a_0$ para que $k a_0^{1-\eta}>D+2$.

Para el valor, se elige $j_0$ entero cercano a $c'T$ e $i_0=j_0-\lfloor C_M(z_-)T\rfloor$. El tránsito corregido entre ambos tiene norma $\le C_r a^\eta B$ por [286, (3)]. Todas las salidas y entradas de interés quedan, en el éxito anterior, a distancia $\le C_D a^{1+\eta}R$ de las referencias respectivas. Los máximos de las oscilaciones corregidas de $Y_{z_-}$ en ambos cortes tienen norma $\le C_{r,D}a^{(1+\eta)/2}B$ por [282, (2)]. Se miden sobre ventanas deterministas antes de escoger el origen. Para un óptimo, $Z_{z_-}$ es exactamente la diferencia de $Y_{z_-}$ entre su salida y su entrada. Las normas anteriores se comparan con $a^{2+\eta}B$ por Markov a orden alto. El cambio de precio en un camino de avance $\Delta i$ es
$$
 Z_p-Z_z
   =T[V_M(z)-V_M(p)-(z-p)c']-(z-p)(\Delta i-c'T).
$$
El primer término es no negativo y a lo sumo $Ca^{2+\eta}B$. El segundo tiene módulo $\le C_D(a/B)a^{1+\eta}R=C_Da^{2+\eta}B$. Esto da la segunda desigualdad de (3) con costo $C_{l,D}a^{-l}$ para cualquier $l$ fijo.

## 4. Segundo comparador y cruce

En los relojes reflejados mediante $(x,s)\mapsto(-x,\lambda-s)$ en tiempo físico, se usa una entrada auxiliar ordinaria fresca de precio $z_+=p+a/B$, independiente de la losa. También se puede tomar independiente de la primera entrada. Los dos ambientes de relojes están ligados por la reflexión. Se unen los fallos de los dos ensayos por sus probabilidades marginales, sin condicionar en el resultado del primero.

Las llegadas $-i$ están centradas en cero, por lo que los centros de origen son $-i-C_M(z_+)T$. Restar $-c'T$ deja $-i-(C_M(z_+)-c')T$, negativo con el margen de (3) por el signo opuesto de [286, (2)]. Los dos extremos de $-I$ y las referencias deterministas $0,-\lfloor C_M(z_+)T\rfloor$ sirven para repetir §3. Los orígenes $u$ satisfacen
$$
 k a^{1-\eta}R\le -u-c'T\le C_D a^{1+\eta}R .
$$
Como $|i|\le DR$ hay al menos un avance de $u$ a $-i$.

Una lista reflejada de cobros en filas $x_1,\ldots,x_b$ tiene $x_1=u+\delta_0$ con $\delta_0=0$ o $1$, $x_b=-i$ y diferencias sucesivas cero o uno. En orden temporal original, $-x_b,\ldots,-x_1$ comienza en $i$ y se realiza desde $i$ con final $j'=-u-\delta_0$. Añadir las permanencias necesarias sólo incrementa el conteo. La diferencia de avance respecto del recorrido reflejado es $-\delta_0$, con cambio afín $-p\delta_0$ de módulo $\le |p|$ y el mismo centrado temporal. Los dos cortes fijos carecen de marcas casi seguramente. El margen $k a_0^{1-\eta}>D+2$ cubre la fila perdida y garantiza $j'>\max J$. Así resulta (4). En particular no se necesita igualdad de campos de semillas bajo reflexión.

Para $i<i'(j)$ y $j<j'(i)$ hay cruce de las dos trayectorias construidas. El corte posterior al encuentro deja la marca en los dos prefijos si ambos la cobraron, con una sola asignación en cada uno. El intercambio construye las dos parejas ordenadas con acceso. La suma de los dos avances y la suma de las duraciones se conservan. Por tanto
$$
 \mathcal H_p(i,0;j,T)+\mathcal H_p(i'(j),0;j'(i),T)
 \ge \mathcal H_p(i,0;j'(i),T)+\mathcal H_p(i'(j),0;j,T).
$$
Aquí se pueden tomar máximos crudos para las parejas cruzadas, pues sus óptimos también se encuentran. El extremo de la pareja que se resta cumple $|y|\le C_D a^{1+\eta}$ en unidades de [286]. Su (1) da simultáneamente un techo en unidades de $B$ de tamaño $C_D Z_T a^{(1+\eta)\xi}$, con $\xi=1/20$. La brecha de exponentes $2+\eta-(1+\eta)\xi>0$ permite pagar el exceso sobre $C_D a^{2+\eta}$ con probabilidad $\le C_{l,D}a^{-l}$ usando los momentos de $Z_T$. Este control funciona en los extremos aleatorios sin independencia de las entradas ni una unión sobre los pares. El resultado sobre las ventanas originales sólo consulta los relojes, así que se conserva al retirar los auxiliares.

## 5. Último nivel y uniformidad

Denoto por $W$ el máximo negativo con piso en las dos ventanas, dividido por $B$, y pongo $\nu=2+\eta$. Se obtiene para cada $a_0\le a\le\epsilon B$ determinista
$$
 \Pr(W>C_D a^\nu)\le C_{l,D}a^{-l}.
$$
Los auxiliares pueden cambiar con el nivel. Se integra la función de cola con $x=C_Da^\nu$ hasta $x_*=C_D(\epsilon B)^\nu$. La integral queda acotada por una constante más $C_{q,l,D}\int_{a_0}^{\epsilon B}a^{q\nu-1-l}\,da$, uniforme si $l>q\nu$. El intervalo es no vacío para $T$ suficientemente grande por la cota inferior de $B$.

En el último nivel se usa la probabilidad $\Pr(W>x_*)\le C_{l,D}B^{-l}$ y la norma cruda de §2 a orden $2q$. Por Cauchy–Schwarz,
$$
 \mathbb E[W^q{\bf1}_{W>x_*}]
    \le C_{q,l,D}T^{q+1}B^{-q-l/2}
    \le C'_{q,l,D}T^{q+1-(8/25)(q+l/2)} .
$$
Basta tomar $l>(17q+25)/4$, que también excede $q\nu$. Los órdenes auxiliares siguen siendo finitos una vez fijado $q$. La potencia de $T$ es entonces negativa y no hay pérdida de $M$. Esto comprueba el paso a momentos sin una restricción de crecimiento entre los dos parámetros.

**Alcance.** La cota inferior mediante cruce es para parejas ordenadas entre las ventanas con separación característica. La cota de momentos en (1) incluye el fallo de acceso gracias al piso. La probabilidad de falta de acceso se obtuvo directamente y es exponencial en la duración física. El máximo de los módulos con premio crudo que vale $-\infty$ en el fallo no tendría la cota de momentos de (1).
