# Corrientes y perfiles de OSBD cerca del eje

**Contacto a todas las edades y movimiento browniano sin restricción de grado**

**Manuscrito de investigación · Tomo IX · 14 de diciembre de 2026**

## Resumen

Para el equilibrio ordinario de OSBD obtenemos un principio de invariancia de la corriente en el tiempo y del perfil en el espacio. Basta que diverjan el tamaño observado y el módulo de la pendiente. Los dos límites se prueban con aproximaciones en norma uniforme media que no requieren fijar una relación entre esas escalas.

La estimación central controla el exceso de contacto para dos destinos deterministas distintos, el de la izquierda a una época igual o posterior o ambos en la misma fila, en la suma sobre todas las aristas y todas las edades. Al pasar una marca de prueba por las demás, contamos las capas enteras desde el extremo izquierdo. El costo en el generador temporal queda acotado precisamente por ese exceso y por la contribución del borde de cada lectura anterior.

El tomo presupone las entradas de equilibrio a precio fijo enumeradas en los capítulos. La aplicación de la identificación interior de varianza se separa de las cotas directas en tiempo y espacio. La auditoría integral de la línea interior sigue abierta.

## Modelo y ley de observación

En la recta, en cada marca del reloj de tasa uno de la fila $i$ ponemos $h_i\gets1+\max(h_i,h_{i-1})$. La pendiente media de los gradientes $\eta_i=h_{i-1}-h_i$ es $r=r(c)$, con velocidad $c=v'(r)>0$ y flujo $j=v(r)$. Ponemos $M=c^{-1/2}$. Así $r\sim-M$ y $j-1\sim M^{-1}$ al acercarse al eje.

Los cortes son deterministas. El perfil de gradientes en cada corte tiene la ley ordinaria de equilibrio independiente de los relojes posteriores. En una fila $y$ fijamos
$$
  Y_t=h_y(t)-h_y(0)-jt,\qquad S_n=h_{y-n}(0)-h_y(0)-rn.
$$
Una marca incrementa la altura de su fila en $f_i=1+\eta_i^+$. Se toma $V(t)=\mathbb E Y_t^2$. Las constantes valen para cada elección de las puntas, sin tomar un supremo en la ley de una punta elegida después de observar los relojes.

## Varianza y normalización

Para algún $d>0$, con $\epsilon_M=\exp(-d\log M/\log\log M)$ y $M$ suficientemente grande, se tienen
$$
 \begin{aligned}
             0&\le V'(t)-j\le C\epsilon_M,\qquad t>0,\\
 j&\le\liminf_n\frac{\mathbb E S_n^2}{M^2 n}
       \le\limsup_n\frac{\mathbb E S_n^2}{M^2 n}\le j+C\epsilon_M .
 \end{aligned}
$$
Por tanto si existe a cada pendiente fija la varianza por sitio $\chi(r)=\lim_n\mathbb E S_n^2/n$, resulta $\chi(r(c))\sim1/c$. En [276] se encuentra otra vía desde la identidad interior de contactos. La prueba de [279] da los dos límites inferior y superior directamente, sin esa identidad.

## De los momentos al contacto

En [268]–[271] se controlan los cambios de velocidad y los momentos a duraciones y longitudes arbitrarias, todavía con pérdidas. Los capítulos [272]–[275] sustituyen el costo de una unión sobre un horizonte creciente por estimaciones bajo la medida de aristas. Para los déficits grandes se emplean dos bandas de trayectorias y el crecimiento obligado de un máximo lateral.

En [276] se combinan esas cotas con la modificación local del tomo VIII. Para una punta tardía a la izquierda o en la misma fila se descuenta la respuesta en el borde de la lectura temprana. Este descuento domina la pérdida de masa de las separaciones.

## Aristas y capas enteras

La comparación de recorridos de [277] permite reemplazar una variación por inserción por la diferencia hacia adelante a tasa media. El test es invariante por traslación vertical y lee sólo una punta $a=(x,t)$ y una lista finita de otras puntas $b=(y,s)$ con $y\ge x$ y $s\le t$, todas deterministas. El error se acota por $C\epsilon_M$ multiplicado por la suma de sus constantes de Lipschitz en esas coordenadas $b$. El control se obtiene antes de normalizar las alturas.

En [278] se comparan incrementos sucesivos con los de un proceso de Poisson independiente de tasa $j$. Para $T\ge1$ el suavizado de poligonales y las cotas de momentos dan un acoplamiento con un browniano estándar sobre $[0,1]$ para $Y_{T\cdot}/\sqrt T$ de costo medio en supremo a lo sumo $C(\epsilon_M+T^{-1/2})^{1/8}$.

## Perfil a toda escala

En [279] se combina el régimen polinómico del tomo V con una extensión de la comparación de bandas. Para $S$ interpolado, $n\ge1$ entero y algún $d_0>0$,
$$
    \left\|\sup_{0\le u\le n}|Y_{M^2u}-S_u|\right\|_4
             \le C M\sqrt n\exp(-d_0\sqrt{\log(2+n)}).
$$
En particular para $n,M\to\infty$ arbitrarios el perfil $S_{n\cdot}/(M\sqrt n)$ converge a movimiento browniano estándar en norma uniforme bajo un acoplamiento. La ley bilateral se obtiene reanclando un intervalo mayor. Para comparar $h_{y+k}(0)-h_y(0)+rk$ con una corriente se reancla también ésta, usando la diferencia entre los tiempos $M^2(n-k)$ y $M^2n$ en la fila $y+n$.

## Alcance para la semilla

Se dispone así de la entrada de equilibrio con la difusividad del eje en toda escala. La ley estacionaria no afirma que la altura de semilla en su característica esté gobernada por un browniano. Faltan la forma en intervalos arbitrariamente pequeños de velocidad y el paso al campo límite fuera del rango del tomo I.

## Bibliografía

* **[Vol]** *Deposición balística unilateral cerca del eje. Fluctuaciones Tracy–Widom GUE y convergencia localmente uniforme al directed landscape*. Tomo I de la investigación cerca del eje, diciembre de 2026.

* **[Forma]** *La forma física de OSBD cerca del eje. Costo de las visitas, pendiente y tres correcciones al centro*. Tomo II de la investigación cerca del eje, diciembre de 2026.

* **[Obs]** *OSBD en un mismo ambiente cerca del eje. Direcciones, acoplamiento y leyes empíricas de las alturas y los campos*. Tomo III de la investigación cerca del eje, diciembre de 2026.

* **[Curvas]** *Trayectorias de OSBD cerca del eje. Acción, confluencia y saltos de las geodésicas del directed landscape*. Tomo IV de la investigación cerca del eje, diciembre de 2026.

* **[Equil]** *Equilibrio y discrepancias de OSBD cerca del eje. Del horizonte estacionario a las brechas entre sitios y entre eventos*. Tomo V de la investigación cerca del eje, diciembre de 2026.

* **[Muestreo]** *Dos leyes de muestreo en OSBD y el modelo libre. Acoplamientos por unidad de masa y observación desde un sitio ocupado*. Tomo VI de la investigación cerca del eje, diciembre de 2026.

* **[Expansion]** *Expansiones de la forma física de OSBD. Grupos de visitas, intervalos certificados y el logaritmo del costo individual*. Tomo VII de la investigación cerca del eje, diciembre de 2026.

* **[Unif]** *Perfiles y contactos de OSBD cerca del eje. Comparación sin restricción de grado y estimaciones de equilibrio a edades crecientes*. Tomo VIII de la investigación cerca del eje, diciembre de 2026.

* **[DFC]** Auditoría de OSBD a densidad fija. Segunda lectura de la prueba común de concavidad y velocidad, versión e25ef6f25cfe027f. Los capítulos [268] y [277] especifican los resultados empleados.

* **[DFA]** Auditoría de OSBD a densidad fija. Segunda lectura de los testigos y las aristas, versión 860f8c6e090241d2. El alcance se detalla en [273]–[275].

* **[DFF]** OSBD a densidad fija, tomo III. Forma y curvatura, versión 1c082de9ff1a19bb. La identificación por ese tomo se invoca por separado en [276, §4].
