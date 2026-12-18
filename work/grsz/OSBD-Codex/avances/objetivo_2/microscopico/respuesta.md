# Derivar la ley de equilibrio en un bloque de gradientes

## 1. Fórmula en variación total

Usamos las configuraciones de [límite](limite.md) con la notación $\omega_j=\eta_j^+-\eta_j^-$, y, para un conjunto finito no vacío $A\subset\mathbb Z$, $Z_A=\sum_{i\in A}\omega_i$. Escribimos $\mu_\rho^A$ para la proyección del equilibrio ordinario al bloque $A$. Al trasladar una pareja de configuraciones marcadas a la posición $i$ se entiende que la masa marcada que estaba en cero se coloca en $i$. Denotamos esa traslación por $T_i$. Entonces para cada test de módulo a lo sumo uno, o equivalentemente como derivada de medidas en variación total,
$$
 \frac{d}{d\rho}\int f\,d\mu_\rho^A
     =\sum_{i\in A}\mathbb E_{\Pi_\rho}
          \left[\frac{f(\eta^+|_A)-f(\eta^-|_A)}{Z_A}
                                    \circ T_i\right].
 \tag{DerivadaBloque}
$$
El cociente se define cero para masa cero, caso ausente en cada sumando bajo el muestreo indicado. La derivada es localmente Hölder, con exponente independiente de $A$. La conclusión incluye los tests con signos y se refiere a la ley marginal de una configuración. No implica diferenciabilidad en variación total de la ley de toda la recta.


Para demostrarlo damos una estimación más general que conserva el tamaño óptimo al aumentar la ventana. Para un intervalo de pendientes $I$ como en [muestreo](muestreo.md), sea
$$
        \nu_I^A
         =\delta^{-1}
           \operatorname{Ley}\big((\eta^+,\eta^-)|_A\,;\ Z_A>0\big)
$$
la medida ordinaria restringida y dividida por $\delta=|I|$. Para un test $g$ de la pareja restringida,
$$
         \nu_I^A(g)=\sum_{i\in A}\mathbb E_{\Pi_I}
                         [(g/Z_A)\circ T_i],
 \tag{Repartir}
$$
donde $\Pi_I$ es la ley por unidad antes de tomar el límite. Basta escribir el indicador como la suma de las $\omega_i/Z_A$ y trasladar al sitio marcado. Por (UnidadTV) esta identidad da el límite $\nu_\rho^A$ al reducir $I$ a $\rho$, en variación total. Basta usar el tamaño $n=\max(1,\operatorname{diam} A)$ en aquella cota. La fórmula con $\Pi_\rho$ se conserva exactamente. Tomando $g=f(\eta^+|_A)-f(\eta^-|_A)$, nulo con $Z_A=0$, a la izquierda se obtiene el cociente de diferencias ordinario. Se concluye (DerivadaBloque) en ambos sentidos y el módulo Hölder por la última parte de (UnidadTV).


## 2. Estimación conjunta en la pendiente y el tamaño

Sea $n$ el número de sitios del menor intervalo entero que contiene a $A$. Para intervalos de pendientes $I,J$ dentro de un tramo de longitud $\varepsilon$, admitiendo también puntos como índices, y $\gamma_1>0$ localmente uniforme,
$$
 \begin{aligned}
   \|\nu_I^A\|&\le C\sqrt n,\\
   \|\nu_I^A-\nu_J^A\|&\le C\sqrt n
                 \min(1,(\varepsilon\sqrt n)^{\gamma_1}).
 \end{aligned}
 \tag{RespuestaTV}
$$
La norma aquí es el supremo sobre tests de módulo a lo sumo uno. Basta tratar $A$ intervalo, pues al ampliar la lista podemos multiplicar por el indicador de masa positiva en la lista original antes de proyectar. La primera cota es (Corto), también por límite. Por (PequenaPotencia) de [pequeña masa](../saltos/pequena.md) y el límite en el bloque fijo,
$$
        \nu_I^A(0<Z_A\le\theta\sqrt n)\le C\sqrt n\,\theta^d
         \qquad(0<\theta\le1)
$$
para algún $d>0$. Para masas mayores aplicamos (Repartir) y (UnidadTV), pagando a lo sumo
$$
       C\,\frac{n}{\theta\sqrt n}\,(\varepsilon\sqrt n)^\gamma .
$$
Si $\varepsilon\sqrt n\le1$ tomamos $\theta=(\varepsilon\sqrt n)^{\gamma/(1+d)}$ para concluir. En particular la derivada de $\mu_\rho^A$ tiene norma a lo sumo $C\sqrt n$ y su oscilación en el tramo está acotada por el segundo mayorante de (RespuestaTV).


Estos órdenes de tamaño admiten un minorante para el intervalo completo. Si $S_A$ es la suma de los gradientes, en $\nu_\rho^A$ el incremento de $S_A$ tiene integral $n$ por (Repartir). Además los dos desvíos $|S_A^\pm-n\rho|/\sqrt n$ tienen normas de todo orden fijo acotadas bajo $\nu_\rho^A/\sqrt n$ en el sentido de integrales de potencias. Para verlo primero tomamos $\delta\sqrt n\le1$ con un extremo en $\rho$. La prueba de (ColaMasa) de [bloque §4](../bloque.md) usa precisamente la oscilación de cada una de las dos alturas en presencia de masa positiva. Aplicar (Raro) allí a los eventos que cubren una oscilación mayor que $u\sqrt n$ en cualquiera de las dos, cada una centrada por su propia pendiente, da costo $\le C_p\delta\sqrt n(1+u)^{-p}$ para cada $p$. La diferencia en los dos centrados es $\le\sqrt n$ y el paso en el bloque fijo se hace por truncamiento.

Por tanto, truncando la función $(S_A-n\rho)/\sqrt n$ a $[-H,H]$ con $H$ constante suficientemente grande, su diferencia aún tiene integral $\ge\sqrt n/2$ en $\nu_\rho^A$. Usar este test dividido por $H$ en (DerivadaBloque) prueba
$$
                       \|(\mu_\rho^A)'\|\ge c\sqrt n
                  \qquad (A\text{ intervalo de }n\text{ sitios}).
$$
La función se mantiene fija al aplicar la derivada en $\rho$. El argumento usa sólo los gradientes ordinarios de **una** pendiente en el test resultante.


## 3. Intensidad marcada de los saltos

Para la familia simultánea de [Busemann](../busemann.md), escribimos $\eta^{s-},\eta^{s+}$ para los gradientes en los dos límites **en la pendiente** en $s$, menor primero al recorrer el parámetro. Para cada bloque $A$ la trayectoria de gradientes sólo cambia por saltos, en número finito en un compacto, por orden e integralidad. No hay saltos en un valor determinista por la media lineal. Para un compacto intervalo $J$ interior y todo test medible acotado $\Psi$,
$$
 \begin{aligned}
 \mathbb E\sum_{\substack{s\in J:\\ \eta^{s+}|_A\ne\eta^{s-}|_A}}
     \Psi(s,\eta^{s+}|_A,\eta^{s-}|_A)
       =\int_J \nu_s^A(\Psi(s,\cdot))\,ds .
 \end{aligned}
 \tag{CampbellPendiente}
$$
Cada salto se cuenta una vez sin distinguir su multiplicidad. En efecto para un test continuo en fecha y acotado, particionamos $J$ en trozos deterministas de malla tendiente a cero. En cada uno con masa positiva usamos los perfiles en sus extremos y como fecha el extremo derecho. La suma converge casi seguramente y está dominada por la norma uniforme del test por el incremento total de la suma de gradientes en el intervalo, integrable. La esperanza en cada trozo es exactamente su longitud por $\nu_I^A$ aplicada al test en su fecha asignada. Por (RespuestaTV) se puede sustituir por la integral del mismo test contra $\nu_s^A$ sobre el trozo con error total tendiente a cero para $A$ fijo. La continuidad en la fecha y convergencia dominada en la medida finita dan la fórmula. Se pasa a tests medibles por identificación de medidas finitas.

La versión ponderada por unidades en el sitio cero, para observaciones sobre toda la recta, es
$$
 \mathbb E\sum_{s\in J}\sum_{k=1}^{\eta_0^{s+}-\eta_0^{s-}}
       \Psi(s,\eta^{s+},\eta^{s-},k)
       =\int_J\mathbb E_{\Pi_s}\Psi(s,\eta^+,\eta^-,k)\,ds .
 \tag{CampbellUnidad}
$$
Para verlo en un cilindro que incluye cero se aplica (CampbellPendiente), usando truncamiento monótono para las sumas no negativas. En $\nu_I^A$ este mismo peso por las unidades de cero da exactamente $\Pi_I$ en la observación. La identidad pasa al límite en cada configuración fija, incluido el número marcado, pues los pesos son entonces finitos. Sumando por todas resulta la igualdad en $\nu_s^A$. Se extiende de cilindros a la sigma álgebra producto por la finitud de las medidas. Así $\Pi_s$ da una versión de la ley de los dos límites en la pendiente vista desde una unidad, continua sobre cada bloque incluso en las fechas donde una desintegración aislada no fijaría versión.

