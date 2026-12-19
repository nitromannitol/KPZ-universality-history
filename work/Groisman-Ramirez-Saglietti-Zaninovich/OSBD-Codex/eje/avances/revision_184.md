# Revisión adversarial de [184] · Déficit y módulo de los cortes

**13 de diciembre de 2026. Dictamen favorable.** Verifiqué [184](184_omision_inicial_y_modulo_de_todas_las_trayectorias.md), versión bdb0eac5bdcf, con [57, (2)], [58, (1), (3)], [59, §§1–5], [87, (1), (8) y §6], [164, §2] y [183, (2)]. No encontré una brecha en (1)–(5). Sirve todo $K,\ell\to\infty$ con $K\le\ell^\nu$ para un grado fijo. La simultaneidad para las cajas, perfiles, perturbaciones, cadenas y cortes se entiende en el acoplamiento a esos parámetros.

## 1. Probabilidad, escalas y redondeos

Las condiciones sobre $R$ dan $K,\ell\ge R^{10000}$. Disminuir el radio de [87, (1)] conserva la comparación en el dominio menor con la precisión y la probabilidad requeridas. Por [183, (2)], tomar $M\le C_*(\log R)^{2/3}$ cuesta fallo $O(R^{-100})$ con $C_*$ suficientemente grande. Así $\sup_{\mathcal D_B}|\mathcal L|=O_B(1+\log^{2/3}R)$. Multiplicar la comparación para $H$ por $\sigma/s_K$ introduce error adicional $O_{B,B_0}(\ell^{-1/2}(1+\log^{2/3} R))=o(R^{-4})$. En [87, §4] la comparación de las puntas físicas con las visitas y el cálculo de centro son simultáneos en los cambios de unidad admitidos.

Para ambos redondeos de [59, §2] cada desplazamiento físico tiene módulo a lo sumo uno. Basta usar $B_0$ ampliado al menos a uno para incluirlos. Las visitas en $[u,v]$ admiten toda lista de marcas de la cadena en el intervalo perturbado con cualquiera de sus inclusiones. Esto sigue valiendo si una punta elegida es una marca. En particular no se descuentan marcas en la frontera a costa de perder una fila obligatoria.

Para dos puntos de $\mathcal D_R$ a distancia máxima $\le R^{-40}$, la cota de [87, (8)] es a lo sumo
$$
 C R\left(R^{-40/3}L_R^{2/3}+R^{-20}L_R^{1/2}\right)
              +C(R^{-36}+R^{-38})=o(R^{-5}),
 \qquad L_R=\log(2+R).
$$
Como en [184, §2], si se reduce $R$ se usa el argumento de [87, §6] al radio reducido. La comparación se hace antes de seleccionar las puntas.

## 2. Omisiones grandes

Por las reglas de [59, §2] cada avance toma una marca de la columna de llegada. Una cadena no vacía visita sin huecos $(l,j]$, con $l=i-1+h$, aun si deja su propia columna inicial sin tomar marca. La cadena vacía tiene $h=m$. Siempre $G_0\le0$.

Sea $L=\ell^{1/4}$, $r=\lfloor h/2\rfloor$ y $d_*=m-h+r$. Se tiene $(m-1)/2\le d_*\le m$ y $m\asymp_B K$. En las filas pertinentes y una ventana física ampliada de longitud $O_B(K\ell)$, el fallo de que cada intervalo de longitud $L$ tenga una marca interior cuesta $O_B(K^2\ell e^{-L/2})$ por una malla de arranques enteros con longitudes $L/2$. Es de potencia arbitraria en $\ell^{-1}$. Desde $u-rL$ se antepone una marca por fila en las columnas $i+h-r,\ldots,i+h-1$, cada una en el interior del intervalo correspondiente. Esto incluye $h=m$, en cuyo caso se usan sólo las marcas añadidas.

Para la terna determinista $(i,j,h)$ en [59, (7)] se usa
$$
 u_0=i\ell-rL,\qquad \mu=(m\ell+rL)/d_*,\qquad
 u_0+d_*\mu=(j+1)\ell.
$$
Los desplazamientos físicos de las dos puntas respecto de estos centros son
$$
 \{Ks\}\ell+\tau x+\delta_1,\qquad
 (\{Kt\}-1)\ell+\tau y+\delta_2 .
$$
Ambos son $O_B(w)$ uniformemente para $\ell$ grande. Es crucial la cancelación exacta de $rL$, que podría ser grande en unidades de $w$. El rango es $d_*\asymp_B K$, $\mu\asymp_B\ell$ y basta aumentar el grado fijo para $d_*\le\mu^{\nu+1}$. La cota de momentos de [59, (7)] usa la parte positiva con apoyo en $\ell$ por [59, (8)] y [58, (3)], que incluye la base de alturas pequeñas respecto de $\mu$.

Hay $O_B(K^3)$ ternas. Con momento $60$ y umbral $K^{1/12}$ el fallo es $O_B(K^{-2})=O_B(R^{-100})$. La altura de visitas de la banda alargada domina $\#\gamma$. Tras restar $\chi$, la contribución de su centro es
$$
 -c_\ell(h-r)+b_\ell r L+c_\ell(m-K(t-s))+b_\ell(\delta_2-\delta_1).
$$
Los primeros dos términos suman a lo sumo $-c h\sqrt\ell$ para $\ell$ grande. Los otros, divididos por $s_K$, son $O(K^{-1/3}+\log(2+\ell)/s_K)=O(K^{-1/3})$. Si $h>K^{1/2}$ queda la cota superior $-cK^{1/6}+K^{1/12}+o(1)$ para $(\#\gamma-\chi)/s_K$. Por $d\le D$, $G_0\le0$ y (2) de [184] esa cantidad es al menos $-D-C_B(1+\log^{2/3}R)$. La contradicción se conserva aunque $\log\ell$ crezca más rápido que cualquier potencia de $K$.

## 3. Identidad de pérdidas

Para $h\le K^{1/2}$, el sufijo es no vacío y
$$
 X-x=(\{Ks\}+1-h)\ell/w+(\tau/w-1)x+\delta_1/w.
$$
En $Y-y$ se usa $\{Kt\}$ en lugar de $\{Ks\}+1-h$. Las distancias espaciales son $O_B(K^{-1/6}+\ell^{-1/2}+\log(2+\ell)/w)$ y las temporales $O(K^{-1/2})$. Todas son $o(R^{-40})$. Las filas de [58, (1)] en $l/K,j/K$ son exactas incluso con índices negativos. El centro de esas visitas menos el nominal es
$$
 -c_\ell h+c_\ell(1+\{Ks\}-\{Kt\})+b_\ell(\delta_2-\delta_1).
$$
Los dos términos finales divididos por $s_K$ son $o(R^{-4})$. Por (2) y (3) de [184] resulta $H-K^{\rm raw}_{(l,j]}(u,v)=c_\ell h+O(s_K R^{-4})$. Esto da los signos de (1). Por no negatividad de las tres pérdidas y $c_\ell\sim\sqrt\ell$ se sigue el tope refinado de $h$. También $Z\ge\mathcal L(z)-D-O(R^{-4})$ en §3. En la opción de visitas el centro es exacto y el mismo límite inferior se obtiene directamente de [87, (1)].

## 4. Localización y cortes arbitrariamente próximos

Para la versión general de [184, §3] los datos cercanos a $z$ son $(e_l,l/K;e_j,j/K)$. En (5) se tiene $\|p\|=O_B(R)$ y $1/R\le h\le4B+5$, de modo que [183, (2)] con el tope de $M$ da $O_B(L_R^{4/3})$ para el residuo. El dominio cabe en [87, (1)]. Para $q=\lceil 2K/R\rceil$ vale $2/R\le q/K\le3/R$.

En la primera salida se parte como en [164, §2]. Los niveles del último prefijo y del inicio del sufijo satisfacen $l\le p_+\le p_-\le j$, $p_--p_+\in\{0,1\}$. Los dos desplazamientos en el contacto tienen módulo en $[R^{1/4}-\ell/w,R^{1/4}+\ell/w]$. Las dos piezas extendidas usan niveles entre $l-q$ y $j+q$, posiciones de módulo $\le R/2$ y separaciones temporales en el rango de (5). Esto cubre una pieza original vacía. Los enlaces se concatenan sin coincidencias de marcas en filas distintas. Al restar los centros de los enlaces queda como exceso sólo $(p_--p_+)c_\ell$ por la posible fila compartida, con una sola asignación de cada marca. La penalización de las dos parábolas es al menos $c_B R^{1/2}$ porque las posiciones extremas tienen módulo $\le B+1$. Supera el costo $O_B(L_R^{4/3})$ y contradice la cota inferior de $Z$.

Una vez localizados los cortes, escribo $V(a,x;b,y)=\mathcal H(x,a/K;y,b/K)$. Para una pieza no vacía entre $a,b$ de peso normalizado $Z_{a,b}$ se tiene
$$
 Z_{a,b}\le V(a-q,e_a;b,e_b)-V(a-q,e_a;a,e_a)
       \le C L_R^{4/3}-\frac{(e_b-e_a)^2}{(b-a+q)/K}.
$$
El enlace termina exactamente a $v_a$ y el centro se suma. Los dos términos consultados tienen altura al menos $q$ incluso cuando $b=a+1$ y los cortes físicos coinciden. Los enlaces de piezas distintas pueden superponerse, pues se suman desigualdades individuales. Sumando sobre a lo sumo tres piezas y reteniendo el cuadrado entre $r,r'$ se obtiene (4).

La extensión de [184, §4] aporta variación $\le h\ell/w=O(K^{-1/6})=o(R^{-1/2})$. Para cada marca elegida por la cadena en la fila $r$ se tiene
$$
 0\le e_r-(t_*-r\ell)/w\le e_r-e_{r-1}+\ell/w .
$$
Esto confirma la cota final, entendida para las marcas de la cadena. Las columnas omitidas sólo intervienen en la extensión de la representación gráfica.
