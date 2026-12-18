# Revisión independiente de [190] · Convergencia variacional y de subniveles

**13 de diciembre de 2026. Dictamen favorable.** Revisé [190, §§1–4](190_convergencia_variacional_y_de_subniveles.md), versión con SHA-256 `ab7acd631aec11915b864d8c7879b0a9946f92bcb6ebdb4eb5f37230142265b9`. Verifiqué la extracción simultánea, las dos desigualdades variacionales, las cotas de Hausdorff y el límite conjunto. No encontré una brecha que obligue a cambiar los resultados.

El régimen es el de [184, §1](184_omision_inicial_y_modulo_de_todas_las_trayectorias.md), con $K,\ell\to\infty$, $K\le\ell^\nu$, parámetros $B,\nu,B_0$ fijos y una misma carta de filas y tiempos. Usé como entradas [183, §§2–3](183_curvas_de_accion_casi_maxima_en_el_paisaje.md), [185, (1)–(2)](185_aproximacion_bilateral_de_las_curvas_por_accion.md), [188, §§1–2](188_cubrimiento_por_coeficientes_de_las_curvas.md) y [189, §§1 y 6](189_variacion_de_las_curvas_al_cambiar_el_deficit.md). En particular distingo las estimaciones para puntas deterministas de las implicaciones que valen en una realización para puntas escogidas con los relojes.

## 1. Subniveles, topología y medibilidad

La parametrización afín es una isometría para la norma uniforme a puntas fijas. Nos deja en el espacio común $\mathcal X=C([0,1])$ aun cuando cambian los tiempos. Para una observación discreta fija hay finitas elecciones de columna inicial y de lista de marcas. El perfil fija el dato inicial de cada una. En cada fila visitada están prescritas las marcas elegidas. Cada corte interior en el sufijo corre por el intervalo cerrado entre la última marca elegida de una fila y la primera de la siguiente. Todas esas elecciones respetan el orden. Los cortes del prefijo y los extremos están fijados, y la cadena vacía tiene representación única. Las inclusiones de las puntas físicas se deciden al ensayar las marcas. Así las imágenes por interpolación y corrección afín son compactas, el ínfimo finito de [190, §1] se alcanza y cada subnivel finito es una unión finita de esas imágenes. Esto permite usar [185, (1)] con el valor $I_{K,z}(f)$ aun si distintas cadenas dan la misma curva.

Para el paisaje, la condición de extremos es cerrada en $(z,f)$. Para cada partición fija en $[0,1]$ la diferencia entre $\mathcal L(z)$ y la suma de sus tramos es continua en $(\mathcal L,z,f)$, usando la topología uniforme en compactos del campo. En una sucesión convergente las consultas de esa partición quedan en un compacto con separación temporal positiva. El supremo de estas diferencias da semicontinuidad inferior sobre la condición de extremos, que se conserva al prolongar por $+\infty$. Para cada $D<\infty$ el conjunto
$$
       \{(z,f):z\in\mathcal D_B,\ I_z(f)\le D\}
$$
es compacto en una realización del evento de [183, §2]. Las cotas (4) y (6) de esa sección se aplican con cualquier cota finita del déficit y dan acotación y equicontinuidad después del cambio de tiempos. Aquí $1/B\le t-s\le2B$.

Para precisar la interpretación en ley, los compactos no vacíos de $\mathcal X$ con $d_{\rm H}$ forman un espacio polaco. Con datos discretos medibles se pueden enumerar las marcas de la caja, comprobar las condiciones y parametrizar los cortes por cubos con parámetros en $[0,1]$. Para saber si una imagen corta un abierto basta usar parámetros racionales. En el paisaje también se obtiene medibilidad en la completación. Por ejemplo, en $\{M\le m\}$ de [183, (2)] para $0\le q\le D$ todas las curvas de costo $\le D$ están en un compacto determinista de $\mathcal X$ por las mismas cotas de [183]. Dentro de él se agota un abierto por compactos. En cada uno la existencia de una curva de costo $\le q$ se prueba proyectando el grafo cerrado de esa desigualdad sobre $(\mathcal L,z,q)$, con variable de existencia en un compacto. La proyección es cerrada. Se agota luego en $m,D$ enteros. Estos ensayos con abiertos dan la medibilidad para Hausdorff. En las cotas de probabilidad se admite distancia infinita ante inviabilidad. Para enunciar convergencia en ley se usa entonces un compacto auxiliar fijo no vacío, como propone [190].

## 2. Extracción y recuperación para puntas elegidas

[87, §§1 y 5] permite el mismo paisaje a lo largo de la sucesión, conservando en cada índice la ley conjunta de sus relojes. Los aciertos de [185] para distintos $D$ usan ese acoplamiento. Para cada $n$ la unión de los fallos hasta $D=n$ es finita y su probabilidad tiende a cero a $n$ fijo. Se eligen índices sucesivamente con esa probabilidad $\le2^{-n}$, usando mayorantes medibles si hace falta. Por sumabilidad se tiene acierto eventual para cada entero $D$, antes de cualquier elección de los datos. No se necesita independencia entre índices.

Una selección de curvas discretas de costo $\le D$ queda, por [185, (1)], a distancia $\le C_D E_R(D)\to0$ de curvas con $I_{z_K}\le D+C_D R^{-3}\le D+1$ eventualmente. Esta ampliación del subnivel basta para la compacidad en sucesiones. Si el límite inferior de los costos es finito, se aplica lo anterior en una subsucesión que lo realiza. Las curvas de comparación convergen al mismo $f$ cuando $f_K\to f$, lo que prueba (1) por semicontinuidad inferior.

Para la recuperación escribo $z_K=(x_K,s'_K;y_K,t'_K)$ y $\gamma$ para la curva original en $[s,t]$. Sean $P_h=(\gamma(s+h),s+h)$ y $Q_h=(\gamma(t-h),t-h)$. Con $0<h<(t-s)/3$ fijo, las dos geodésicas de empalme tienen duraciones positivas para $K$ grande. Por la aditividad de [188, §2], las tres acciones originales son finitas si $I_z(f)<\infty$. Reemplazando los dos extremos por geodésicas, el déficit de la nueva curva menos $I_z(f)$ es a lo sumo
$$
 \begin{split}
 &\mathcal L(z_K)-\mathcal L(z)\\
 &\quad+\mathcal L((x,s);P_h)-\mathcal L((x_K,s'_K);P_h)\\
 &\quad+\mathcal L(Q_h;(y,t))-\mathcal L(Q_h;(y_K,t'_K)).
 \end{split}
$$
En efecto las acciones suprimidas están acotadas por arriba por los dos valores originales correspondientes. La expresión tiende a cero a $h$ fijo. Al diagonalizar se pueden exigir a la vez el orden de los tiempos y el error tendiente a cero. Cada parámetro interior fijo acaba en la parte conservada, en tiempos que convergen al tiempo original. La convergencia puntual y la compacidad ya verificada dan convergencia uniforme hasta los extremos. [185, (2)] proporciona ahora las representaciones discretas para los datos prescritos, con ambos errores tendiendo a cero. Si $I_z(f)=+\infty$ basta tomar $f_K=f$.

La diagonal de los empalmes puede depender de la realización, de las puntas y de $f$. La extracción probabilística previa sirve a la vez para todas estas elecciones. No se pidió unicidad de ninguna de las geodésicas empleadas aquí.

## 3. Dos inclusiones al mismo nivel y tasas

Ahora $z,q$ son deterministas aunque puedan variar con $K$, con $0\le q\le D$. Fijo $\eta=C_0 R^{-3}>0$ común a ambos sentidos de [185] para $D+1$. Para $K$ grande tomamos en [189, (1)–(2)]
$$
     q'=q+\eta\le D+1,\qquad q''=(q-\eta)_+,\qquad
     \delta=q'-q''\in[\eta,2\eta].
$$
Así $0<\delta\le q'$ incluso cuando $q=0$. Se aplica [189] con cota superior $D+1$ bajo la ley marginal del paisaje. Unimos su fallo con el de [185], sin condicionar por este último. En los aciertos se tiene $d_{\rm H}(\mathcal C_z(q'),\mathcal C_z(q''))\le r$ y el subnivel discreto es no vacío.

* Si $q\ge\eta$, toda curva discreta de costo $\le q$ dista a lo sumo $C E_R(q)$ de $\mathcal C_z(q')$, cuyos puntos distan a lo sumo $r$ de $\mathcal C_z(q'')\subset\mathcal C_z(q)$. Recíprocamente, toda curva de $\mathcal C_z(q)$ dista a lo sumo $r$ de $\mathcal C_z(q'')$, y cada curva de este último conjunto tiene un aproximante discreto a distancia $\le C E_R(q)$ y costo $\le q''+\eta=q$. Esto incluye $q=\eta$.
* Si $q<\eta$, $\mathcal C_z(q'')$ tiene casi seguramente un único elemento por [183, §3]. Así el diámetro de $\mathcal C_z(q')$ es $\le2r$. Cada curva discreta de costo $\le q$ dista a lo sumo $C E_R(q)$ de esa familia y por tanto a lo sumo $C E_R(q)+r$ de la única geodésica, que pertenece a $\mathcal C_z(q)$. En sentido inverso basta usar un óptimo discreto, que aproxima por [185, (1)] algún elemento de $\mathcal C_z(\eta)\subset\mathcal C_z(q')$ con error $\le C E_R(0)$. Por el diámetro, ese óptimo queda a distancia $\le C E_R(0)+2r$ de cada curva de $\mathcal C_z(q)$. Para $q=0$, la distancia de Hausdorff al conjunto formado por la única geodésica es exactamente el máximo de las distancias a la geodésica, lo que permite usar [187, (2)] a la resolución de potencia indicada allí.

Las inclusiones anteriores se aplican a cada perfil entre semilla y plano, con las perturbaciones e inclusiones permitidas, y a las visitas completas. [185, (2)] permite empezar en la primera columna con dato cero para cualquier perfil. El déficit se evalúa contra el máximo de la observación correspondiente. Así se obtiene el supremo sobre los datos con un único fallo común. De $\delta\le2 C_0 R^{-3}$ se siguen (3) y (4), incluida la cota $O_r(R^{-3})$ de (3) a precisión fija.

Para verificar (5) pongo $m=u\Lambda_2^{2/3}$ y $r=v(\Lambda_2/\Lambda)^{2/3}$. Con $u,v$ fijos positivos se tiene eventualmente $m\ge1$, $0<r\le1$ y
$$
     N_*(m,r)
       = u^{3/4} v^{-3/2}\Lambda
              \sqrt{\frac{\log((2u/v)\Lambda^{2/3})}{\Lambda_2}} .
$$
El cociente en la raíz tiende a $2/3$. Se elige $u$ para $cu^{3/2}\ge A$ en la cola de (4), luego $v$ para $C N_*\le\Lambda$ eventualmente. El último término de (4) queda en $O(R^{-2})$ y $E_R(q)=O_D(R^{-1/2})$ se absorbe en el umbral. Así se verifican los dos exponentes de (5).

## 4. Umbrales variables, unidades y ley conjunta

En la extracción de §2, para $z_K\to z$ y $0\le q_K\to q$ finito, cualquier exceso de las familias discretas a distancia positiva fija de $\mathcal C_z(q)$ produciría por compacidad una subsucesión convergente y por (1) un límite en $\mathcal C_z(q)$, contradicción. Para la distancia en sentido inverso, si $q>0$ y no hay salto, se toma una red finita con costos estrictamente menores que $q$, posible por [189, §6]. Cada curva de la red tiene margen positivo para aplicar (2) y quedar eventualmente por debajo de $q_K$. Si $q=0$ y la geodésica es única, la primera inclusión y la no vacuidad eventual bastan.

Las condiciones sobre el límite valen casi seguramente para cada par determinista $z,q$, por [189, §6] si $q>0$ y [183, §3] si $q=0$. Para datos escogidos con los relojes se conserva el argumento por realización bajo las condiciones de continuidad o unicidad expresadas en [190, §4]. Las tasas de §3 conservan la restricción a puntas y umbral deterministas. La sucesión puntual de [187, §3] tiene límite determinista $(0,0;0,1)$ y queda cubierta.

Con divisor $\sigma$ el umbral se transforma en $q_K\sigma/s_K$. Con $\alpha=\tau/w\to1$ en OSBD, las puntas nominales tienen posiciones $\alpha x_K,\alpha y_K$ y las perturbaciones físicas se mantienen. Dan la misma caja. Si $F$ es la representación nominal en esas puntas y $l_K$ interpola $x_K,y_K$ en $[0,1]$, la representación ajustada a las puntas originales usando $w$ es $F+(1-\alpha)l_K$. Usando $\tau$ para las posiciones es exactamente $F/\alpha$. Ambas difieren de $F$ en $o(1)$ uniformemente sobre los subniveles acotados en la extracción, por la compacidad ya probada. Esta extensión a unidades equivalentes es cualitativa.

Finalmente, para una lista finita de estas observaciones en la misma carta se usa el criterio de subsucesiones en el mismo acoplamiento. Los campos se interpolan como en [58, §5] y [59, §6] con el centro de cada convención. [87, (1), §5] da la aproximación en cada compacto ampliado y el módulo del paisaje controla el paso de la malla. Para unidades sólo equivalentes se hace primero el cambio nominal de posiciones y divisor, con el centro ajustado. Se obtiene la convergencia conjunta en el producto de los espacios de campos continuos con topología uniforme en compactos y los espacios de compactos de curvas con $d_{\rm H}$. Si hay aleatoriedad adicional en la elección de perfiles, se pueden adjuntar al acoplamiento en cada índice los observables discretos por su ley condicional original dados los relojes. Los espacios de estos observables son borelianos estándar y las cotas simultáneas valen para todos los perfiles. El rango $K=T^{a+o(1)}$ para $0<a<1$ fijo satisface las hipótesis eligiendo $\nu>\max(1,a/(1-a))$. Esta conclusión no exige identificar los relojes de distintos índices de la sucesión.
