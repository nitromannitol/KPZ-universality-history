# Omisión inicial y módulo de todas las trayectorias de déficit acotado

**13 de diciembre de 2026.** Trabajamos en el acoplamiento del primer tomo sin cambiar los relojes de las cajas. Descomponemos la pérdida de una cadena de OSBD y controlamos sus cortes. No suponemos una cota inferior de potencia para el crecimiento del número de columnas en función de la pendiente.

## 1. Cajas, perfiles y déficit

Sean $K,\ell\to\infty$, $K\le\ell^\nu$ con $\nu\ge1$ fijo. Tomamos $w=w_K=2\ell K^{2/3}$, $s_K=\sqrt\ell K^{1/3}$, $T=K\ell$, $b_\ell\in\partial^+g(\ell)$ determinista y $c_\ell=g(\ell)-\ell b_\ell$. Usamos el acoplamiento de [87, (1)] con $R=K^\epsilon$. Disminuimos $\epsilon$ si hace falta para tener $K^{1/10},\ell^{1/10}\ge R^{1000}$. Tomamos todas las cajas $z=(x,s;y,t)\in\mathcal D_B$ de [183, §1] para $B\ge2$ fijo. Sea $i=\lfloor Ks\rfloor$, $j=\lfloor Kt\rfloor$.

En OSBD usamos las columnas de $i$ a $j$, su número $m=j-i+1$, y los tiempos físicos
$$
       u=Ts+\tau x+\delta_1,\qquad v=Tt+\tau y+\delta_2 .
$$
Aquí $|\tau/w-1|+|\sigma/s_K-1|\le B_0\ell^{-1/2}$ y $|\delta_i|\le B_0\log(2+\ell)$, con cualesquiera de las inclusiones en las puntas y $B_0$ fijo. El centro nominal es $\chi=K g(\ell)(t-s)+b_\ell\tau(y-x)$. Sea $H$ la altura cruda en la última columna desde cualquier perfil de [59, §1].

Una cadena admisible $\gamma$ para ese perfil parte de una columna con dato inicial $G_0>-\infty$ y tiene peso $G_0+\#\gamma$, con las reglas de [59, §2]. Si toma marcas, visita un sufijo $(l,j]$ de las columnas, sin omisiones dentro de él. Escribimos $h=l-i+1$ para el número de columnas anteriores a la primera marca. Para la cadena vacía $h=m$. Sea
$$
                d=\frac{H-G_0-\#\gamma}{s_K}
$$
su déficit. Para la estimación de pérdidas usamos siempre $s_K$. Con el divisor $\sigma$ el déficit se multiplica por $s_K/\sigma$.

Fijemos $D<\infty$. Salvo probabilidad $O_{B,D,\nu,B_0}(R^{-100})$, simultáneamente en todos los datos y las cadenas de déficit $d\le D$, los valores son finitos, se tiene $h\le K^{1/2}$ y
$$
     \left|d-\frac{K^{\rm raw}_{(l,j]}(u,v)-\#\gamma}{s_K}
              -\frac{c_\ell h}{s_K}+\frac{G_0}{s_K}\right|
                                                \le C R^{-4}.     \tag{1}
$$
Las visitas usan extremos cerrados en $(u,v)$ como par de argumentos, es decir el intervalo $[u,v]$. En particular las tres pérdidas
$$
     \frac{K^{\rm raw}_{(l,j]}(u,v)-\#\gamma}{s_K},\quad
              \frac{c_\ell h}{s_K},\quad -\frac{G_0}{s_K}
$$
son no negativas para $K,\ell$ grandes y $h\le C K^{1/3}(d+R^{-4})$. Se incluye en el evento el control de [87, (1)] y los controles del paisaje indicados en §2. Se permiten las selecciones según los relojes.

También usaremos una caja de visitas completas con $l=i$, $m=j-i$, $h=0$, $G_0=0$, $u=i\ell+w x$, $v=j\ell+w y$, columnas $(i,j]$, centro $\chi=m g(\ell)+b_\ell w(y-x)$ y $H=K^{\rm raw}_{(i,j]}(u,v)$. Para esa opción (1) es identidad.

## 2. Estimación de las pérdidas

Además de [87, (1)], pedimos en [183, (2)] que $M\le C_*\log^{2/3} R$ con $C_*$ suficientemente grande para que el fallo sea $O(R^{-100})$. En las veces que se usa [87, (8)] se pide también el acierto de esa cota, que cuesta fallo de orden arbitrario en $R$ por su §6. En particular para dos consultas en $\mathcal D_R$ cuyas cuatro coordenadas difieran a lo sumo en $R^{-40}$ se tiene error $\le R^{-5}$ al cambiar las puntas del paisaje. Se usan los mismos sucesos antes de elegir las consultas. Tomando $R$ del tamaño original de [87] o repitiendo el módulo de su §6 para el radio reducido se conserva esta afirmación.

En el acierto y en los compactos fijos de las consultas,
$$
               (H-\chi)/s_K=\mathcal L(z)+O(R^{-4}).              \tag{2}
$$
En efecto se usa [87, (1)] y la posible diferencia entre $\sigma$ y $s_K$ cuesta $O_B(\ell^{-1/2}\log^{2/3}R)$ en esas unidades. El paisaje en el compacto tiene módulo $O_B(1+\log^{2/3}R)$ por [183, (2)].

Para OSBD excluimos $h>K^{1/2}$ por el argumento de [59, §§4–5]. Detallamos la probabilidad. La ampliación de la ventana y la presencia de una marca en cada intervalo de longitud $\ell^{1/4}$ cuestan fallo de potencia arbitraria en $\ell$ por unión polinómica. Al anteponer $\lfloor h/2\rfloor$ visitas como allí, se usa el origen $u_0$ de [59, §5] en la estimación [59, (7)]. Las puntas físicas pueden variar en $O_B(w)$ dentro de la ventana ensayada, incluidas las perturbaciones y las dos unidades espaciales permitidas, puesto que $\log(2+\ell)=o(w)$. Hay $O_B(K^3)$ ternas de índices. La cota [59, (7)] con momento $q_0$ frente al nivel $K^{1/12}$ da probabilidad total de fallo $O_{q_0}(K^{3-q_0/12})$, que podemos tomar $O(R^{-100})$. Se obtiene la cota superior de esa sección para el número de marcas menos $\chi$, dividido por $s_K$,
$$
       -c\, h/K^{1/3} + K^{1/12}
                        +O_B(K^{-1/3}+\log(2+\ell)/s_K).
$$
El costo $\lfloor h/2\rfloor b_\ell \ell^{1/4}$ se absorbió en la pérdida de filas, usando [57, (2)]. Esta cota cubre también la opción vacía y es incompatible con (2), $G_0\le0$ y $d\le D$ porque $h/K^{1/3}>K^{1/6}$.

Si $h\le K^{1/2}$, ponemos
$$
             X=\frac{u-l\ell}{w},\qquad
             Y=\frac{v-j\ell}{w}.
$$
Los datos $(X,l/K;Y,j/K)$ difieren de $z$ en $O_B(K^{-1/6}+\ell^{-1/2}+\log(2+\ell)/w)$, menor que $R^{-40}$ para $K$ grande.
Por [87, (1)] y el módulo usado al principio,
$$
         \frac{K^{\rm raw}_{(l,j]}(u,v)-c_\ell(j-l)-b_\ell(v-u)}
                   {s_K}=\mathcal L(z)+O(R^{-4}).                 \tag{3}
$$
Como $j-l=m-h$, la diferencia del centro aquí sustraído con $\chi$ es $-c_\ell h+O_B(\sqrt\ell+\log(2+\ell))$ por [57, (2)]. Restando (2) y (3) se obtiene (1). Se usó $c_\ell\sim\sqrt\ell$ para el corolario sobre $h$.

Las comparaciones simultáneas se hacen en la realización común para todas las puntas reales. Cuando se consulta un nivel entero $l$ mediante el campo de [58] en tiempo $l/K$ se tiene exactamente $\lfloor K(l/K)\rfloor=l$, también para índices negativos.

## 3. Módulo a escala de la comparación

Para el sufijo de una cadena del enunciado elegimos cortes $u=v_l\le\cdots\le v_j=v$ que encierran en $[v_{r-1},v_r]$ las marcas de cada fila $r$. Sean
$$
                  e_r=(v_r-r\ell)/w,\quad l\le r\le j,
                        \qquad L_R=\log(2+R).
$$
En el mismo acierto, simultáneamente en todos los cortes de esas cadenas,
$$
              |e_{r'}-e_r|
                \le C L_R^{2/3}\sqrt{|r'-r|/K+R^{-1}} .           \tag{4}
$$
De hecho vale para **cualquier** cadena con visitas a todas las filas $(l,j]$ cuyos datos inicial y final en esas coordenadas estén a distancia $\le R^{-40}$ de un $z\in\mathcal D_B$ y cuyo valor
$$
                    Z=\frac{\#\gamma-c_\ell(j-l)-b_\ell(v-u)}{s_K}
$$
sea $\ge\mathcal L(z)-D-1$. Nuestras cadenas satisfacen esta condición por (1) y (3). Se permiten asimismo las de la segunda opción de §1.

Para la prueba pongamos $q=\lceil 2K/R\rceil$. En consultas a niveles enteros $a<b$, posiciones $X',Y'$, duraciones reescaladas $h=(b-a)/K$ en $[1/R,4B+5]$, tiempos de módulo $\le 2B+4$ y $|X'|,|Y'|\le R/2$,
$$
   \left|\mathcal H(X',a/K;Y',b/K)+\frac{(Y'-X')^2}{h}\right|
                                               \le C L_R^{4/3}.    \tag{5}
$$
Se usó (2) de [183] con el evento de §2 y la comparación de [87]. Aquí $\mathcal H$ es el campo de [58, (1)] en sus unidades exactas. Un enlace de $q$ filas con posiciones iguales tiene en particular valor normalizado $\ge-C L_R^{4/3}$.

Primero todos los cortes y marcas tienen posición de módulo $\le R^{1/4}$. En caso contrario se hace el recorrido continuo de [164, §2], paralelo primero al eje de filas hasta la nueva fila y luego al de tiempos hasta el próximo corte. Se corta cuando la posición alcanza por primera vez el módulo $R^{1/4}$. Se añade al inicio un enlace de $q$ filas en la posición inicial y al final otro de $q$ filas en la final. Ambas piezas extendidas tienen duraciones reescaladas entre $1/R$ y $4B+5$ y en el corte sus posiciones distan en módulo de $R^{1/4}$ a lo sumo $\ell/w$. Si se corta dentro de una fila se asigna a uno solo de los lados la eventual marca en el corte. La posible aparición de esa fila en ambas piezas cuesta a lo sumo $|c_\ell|/s_K$ en la comparación de centros, como en [164, (5)]. Por (5) de esta nota y tras restar los enlaces,
$$
                        Z\le -c_B R^{1/2}+C_B L_R^{4/3}
                                                  +|c_\ell|/s_K,
$$
imposible por la hipótesis sobre $Z$ y la cota de $\mathcal L(z)$.

Tomemos $r<r'$ en la lista de cortes. Separamos el prefijo hasta $r$, el tramo de $r$ a $r'$ y el sufijo restante. Para cada pieza no vacía anteponemos un enlace de $q$ filas en su posición inicial. Por concatenación en esa pieza y (5), su valor normalizado sin el enlace es a lo sumo
$$
                   C L_R^{4/3}-\frac{(e_b-e_a)^2}{(b-a+q)/K}
$$
si $a,b$ son sus niveles. Es irrelevante que un enlace interseque las filas de otras piezas porque sólo se usa para acotar un valor por vez. Sumando, descartando los cuadrados exteriores y usando la cota inferior de $Z$ se obtiene (4).

## 4. Incluir las columnas sin marcas

Para OSBD extendemos los cortes al intervalo entero $[i-1,j]$ tomando $v_r=u$ si $i-1\le r\le l$. La variación de $e_r$ en la parte que se agrega es $\le h\ell/w=O(K^{-1/6})$. Por (4) la misma cota de módulo allí demostrada vale en todo el intervalo ampliado, ajustando la constante. En particular todas las marcas de una fila tienen posiciones que difieren de la de su corte final en
$$
                O\big(L_R^{2/3}R^{-1/2}+\ell/w\big).
$$
En efecto se sitúan entre los dos cortes de la fila y el paso de nivel cuesta $\ell/w$. Esta estimación se refiere a la representación gráfica de una cadena. Los cortes anteriores a la primera marca codifican las columnas sin visitas y no añaden ninguna marca a la trayectoria de OSBD.
