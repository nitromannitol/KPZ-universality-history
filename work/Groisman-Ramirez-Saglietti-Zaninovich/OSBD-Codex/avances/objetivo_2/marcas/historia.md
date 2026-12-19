# La observación a ambos lados de una marca

## 1. Ventanas temporales simétricas

En el caso temporal de [promedio](promedio.md) admitimos también observar la historia en el rectángulo de filas $[-n,n]$ y tiempos relativos $[-n,n]$ alrededor de cada marca en la fila cero. Esto incluye todos los relojes, ambos perfiles de gradientes y los aumentos de cada altura desde el borde temporal inferior, con los dos lados de cada actualización y el número dentro del envío de la marca elegida.

Para precisar la media, partimos a tiempo $-n$ de $\nu_J$ de [medida invariante](../microscopico/infinita.md), con $J=I$ o $J=\rho$. Sorteamos los relojes desde entonces, imponemos una marca adicional en la fila cero a tiempo cero y usamos el envío de discrepancia $A_0$ de esa marca. Integramos el test sumando sobre sus unidades y dividimos por
$$
                  c_J=\begin{cases}c_I,&J=I,\\ c,&J=\rho.\end{cases}
$$
Se obtiene una medida de probabilidad $\Pi^{\rm t,n}_J$ por invariancia. Si en vez de sumar contamos una vez el evento con $A_0>0$ y dividimos por $\lambda_t(J)$ obtenemos $P^{\circ,n}_{t,J}$. Las restricciones sin pasado coinciden con [cortes](cortes.md) y [Palm por punto](../microscopico/intensidad.md). Se tiene consistencia en $n$ por la misma invariancia. Con $J=I$ son las leyes de la observación típica ordinaria por unidad o por evento. Basta la inserción de una marca en el proceso de Poisson y la traslación temporal. La división por $\delta$ en $\nu_I$ se cancela con la intensidad física en la normalización, pues el test con su peso se anula en la diagonal.

Entonces (PromedioUnidad) sigue valiendo para estos tests de radio $n$, centrados por la media de $\Pi^{\rm t,n}_I$.

**Prueba.** En [cortes §1](cortes.md) y [transición](transicion.md) la proyección de la lista se hace con el mismo peso y los mismos datos. Todos los cortes anteriores a la celda elegida quedan antes del rectángulo de observación por $R_m^{3/2}\gg R_0/c+n$. En [vertical §3](vertical.md), si el tiempo elegido está en $J_h$, el intervalo centrado de radio $n$ queda en $[0,R/c]$ de la madre porque $w<1$ es fijo y $n/R\le b^{-49m}$. Para $m$ grande las filas de la lectura y la fila extra del gradiente se mantienen en $|y|\le 3w/4$ durante todo ese intervalo, pues $(n+1+cn)/R\le w/4$. Son comunes los relojes y se identifican exactamente todas las lecturas en el éxito por (PersistenciaTiempo), incluyendo los aumentos por diferencia de las alturas. La identificación sobre la continuación propuesta se usa en la observación definitiva sólo si no se salió de la parte activa. Esto da (PasadoTemporal) extendido.

Para (LeerTubo) de [tubos](tubos.md) mantenemos los tubos y los cortes. Leemos en §2 los gradientes de $[x-LR,x+LR]$ a tiempo $t-n$ en vez de $t$, con la misma pareja y masa $Z_*$ en ese nuevo instante. Los tubos característicos de radio $HR$ en la última duración $S$ hasta $t-n$ cubren el tramo desde $s_C$ y su desplazamiento adicional hacia el centro de $\mathcal B_C$ es a lo sumo $cn$. En el tramo considerado se aplica el control a todos los óptimos pues los prefijos se pueden prolongar hacia atrás al equilibrio anterior. Las pruebas de fallo se leen desde $t-n-T_j$ y la muestra renovada tiene la misma ley reciente condicional al pasado anterior a esa hora. Los argumentos con (Raro) y los momentos no cambian. En §3 el cono de gradientes se toma desde $t+R/c+n$ hasta $t-n$, con longitud adicional Poisson de media $R/c+2n$. Así se cubren los envíos desde la izquierda hasta el final de la historia de la última marca. Para el cono de la altura basta ir desde $t+R/c$ hasta $t-n$, con media $R/c+n$. Se aumentan $L$ y luego $D$ pues $n\le R$. La masa enviada en la celda es a lo sumo la enviada desde $t-n$ hasta $t+R/c$ y todo el rectángulo de relojes de las lecturas cabe en el tubo. Los fallos adicionales siguen siendo independientes de los dos perfiles a $t-n$. Esto da (LeerTubo). La ortogonalidad y las estimaciones en [promedio §§2–3](promedio.md) valen sin cambios.

## 2. Leyes locales para la historia completa

Para $J,J'$ en un tramo de pendientes de longitud $\varepsilon$ en el compacto, incluyendo puntos, se tiene
$$
  d_{\rm TV}(\Pi^{\rm t,n}_J,\Pi^{\rm t,n}_{J'})
    +d_{\rm TV}(P^{\circ,n}_{t,J},P^{\circ,n}_{t,J'})
                  \le C\min(1,(\varepsilon\sqrt n)^{a})
 \tag{HistoriaTV}
$$
con $a>0$. El sesgo por evento se obtiene del sesgo por unidad multiplicando por $c_J/(\lambda_t(J) A_0)$ y olvidando el número, con factor acotado y variación $O(\varepsilon^{a_0})$ en su constante por (PalmLocal) y (CU). Basta por tanto probar el primer término.

Para ello usamos la siguiente representación alternativa de la primera ley. A tiempo $-n$ tomamos la unidad en cero bajo $\Pi_J$, con los relojes independientes hasta tiempo $n$. A tiempo $0-$ miramos su posición $V$ y número actual. Retenemos la muestra si el envío al imponer una marca en $V$ a tiempo cero incluye esa unidad. En el éxito insertamos esa marca, conservamos la etiqueta de la unidad en el envío y trasladamos la observación a $V$. Este procedimiento de aceptación tiene probabilidad $c_J$ y la ley condicional pedida. En efecto se aplica el transporte bajo $\nu_J$ como en [infinita §3](../microscopico/infinita.md), ahora enviando desde cada posición de unidad en $-n$ a su posición en $0-$ el test, evaluado tras insertar en la posición de llegada, con indicador de aceptación. Cada posición de llegada considera su propia inserción en el ambiente ordinario. La esperanza recibida en cero es la fórmula de §1 antes de normalizar. El test uno da la probabilidad de aceptación.

Acoplamos las entradas en radio $\lceil D n\rceil$ para $D\ge D_0$ por (UnidadTV) de [límite](../microscopico/limite.md) y usamos los mismos relojes futuros. Salvo costo $C e^{-dDn}$, en ambas muestras $0\le V\le Dn/4$ y la información necesaria hasta tiempo $n$ queda determinada dentro de ese radio si se conocen las entradas allí. Para la primera afirmación basta la sucesión de relojes de filas consecutivas que exige el avance, dominado por una cuenta Poisson de media $n$. Para la segunda, para cada posible posición de la inserción pedimos que se pueda leer la evolución de todos los gradientes entre $-n$ y $\lfloor Dn/4\rfloor+n$ durante ese tiempo, incluida la trayectoria hasta $0-$. En la dependencia desde la fila extrema izquierda $-n$ hacia filas anteriores intervienen sólo las marcas de las filas $<-n$, sin la inserción. Su longitud es Poisson de media $2n$. La evolución a la derecha sólo pide información de la izquierda. Tomando $D_0$ grande el margen sobra. En el éxito hay igualdad de las decisiones y las lecturas si coinciden las entradas marcadas. Por la cota inferior de $c_J$ y (UnidadTV) el error de las leyes condicionales es así a lo sumo
$$
                 C\left((\varepsilon\sqrt{Dn})^\gamma+e^{-dDn}\right).
$$
Para $\varepsilon\sqrt n\le1$ no nulo tomamos $D=D_0/(\varepsilon\sqrt n)$ y reducimos el exponente. Esto prueba (HistoriaTV).
