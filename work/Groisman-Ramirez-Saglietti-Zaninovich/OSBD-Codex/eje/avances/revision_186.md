# Revisión adversarial de [186] · Inclinaciones y diámetro de incrementos

**13 de diciembre de 2026. Dictamen favorable a (1)–(5).** Revisé [186](186_inclinaciones_y_diametro_de_incrementos.md), versión 2f0afdfe458b, con [183, §2](183_curvas_de_accion_casi_maxima_en_el_paisaje.md), [166, (1) y §4](166_ley_conjunta_de_observaciones_cercanas_y_separadas.md) y [87, §6](87_tasa_del_campo_en_un_dominio_creciente.md). La ganancia exponencial de (3) conserva el factor $a$. Las constantes son uniformes para puntas deterministas en $\mathcal D_B$. La partición, los tiempos de evaluación y la forma lineal en los ensayos probabilísticos se fijan antes de observar el paisaje.

## 1. Traslaciones, máximos y diámetro a tiempos fijos

Para una traslación determinista $\eta$ de los nodos internos, prolongada por cero en los extremos, en la hoja del tramo $i$ se toma en [166, (1)] escala uno, traslación temporal cero y
$$
 v_i=(\eta_i-\eta_{i-1})/h_i,\qquad e_i=\eta_{i-1}-v_i u_{i-1}.
$$
La corrección de la parábola da exactamente $J$ evaluada en las dos posiciones trasladadas. Por [166, §4] esto conserva la ley de la hoja como función de ambas posiciones. Aunque las velocidades puedan crecer al refinar la partición, aquí basta la identidad de ley para cada par de parámetros finitos. Por [87, §6] hay independencia como funciones para los intervalos abiertos disjuntos, incluidos los que comparten un tiempo de frontera. Su ley producto permite transformar las hojas por separado. Al sumar se tiene $P(\cdot+\eta)\stackrel{\rm ley}=P$ en el espacio de funciones continuas. Esta operación sólo utiliza las hojas de los tramos.

El término mixto de la energía es cero por $\sum_i(\xi_i-\xi_{i-1})=0$. Así, la suma de pesos de la lista es $P(\xi)-Q(\xi)-(y-x)^2/H$. Por composición el máximo de $P-Q$ es $J(z)$. Por [183, §2], completando cada lista por geodésicas, el déficit de la curva obtenida es exactamente $N(0)-P(\xi)+Q(\xi)$. Recíprocamente la lista de cualquier curva tiene déficit a lo sumo el de la curva. Esto justifica la igualdad de los conjuntos de nodos en inclinación cero.

Se tiene $\|\xi\|_\infty^2\le H Q(\xi)$ por Cauchy. A partición fija, [183, (2)] da $|P(\xi)|\le C M(1+\|\xi\|_\infty)$, suficiente para coercividad localmente uniforme en $\theta$. Evaluando además en cero resulta $|N(\theta)|\le C(1+M^2+\theta^2)$ con constante que aquí puede depender también de $\lambda$. Los conjuntos de déficit inclinado $\le a$ son compactos no vacíos. El máximo es medible conjuntamente en muestra e inclinación por supremo racional. Para el diámetro, con umbrales estrictos relajados en $1/m$, la densidad de los racionales permite calcularlo sobre pares racionales. El límite decreciente coincide con el diámetro buscado porque los pares aproximantes están en el compacto de déficit $\le a+1$ y todo punto límite satisface el umbral cerrado.

Con $\xi=\xi'+\theta v/2$ el objetivo es
$$
 P(\xi'+\theta v/2)-Q(\xi')+\theta^2 V_\lambda/4 .
$$
Se obtienen las leyes de $N(\theta)$ y $Y(\theta)$ de [186], ya que $\lambda$ cambia en una constante. La segunda diferencia en una misma muestra es no negativa por convexidad. Si hay dos valores de $\lambda$ a distancia $r$ o mayor entre los nodos de déficit $\le a$, evaluar en los extremos da la cota inferior $br-2a$. Con $b=4a/r$ el cociente de la esperanza $b^2 V_\lambda/2$ por $2a$ es el de (1). Para un incremento centrado $q$ y $0<h<H$, la energía mínima es $q^2/h+q^2/(H-h)$, alcanzada con pendientes $q/h$ en el tramo y $-q/(H-h)$ en todo el complemento. También vale si el complemento tiene una sola componente. Para $h=H$ o forma nula el diámetro es cero. Queda verificado (2).

## 2. Control común en la inclinación y cola de (3)

El paso que exige cuidado es que el déficit original $d$ de un nodo admisible para $\theta$ puede superar uno. La demostración de [183, (6)] vale para todo déficit finito, con la dependencia en $\sqrt d$ que se muestra allí. La uniformidad del módulo para $d\le1$ es una consecuencia adicional. La construcción y las estimaciones de [183, §2] valen en un evento común, incluso si los nodos y $d$ se escogen en la muestra.

Como $h\le 2B$ y $|l'|\le2B^2$, al dividir el módulo por $\sqrt h$ la recta cuesta $O_B(1)$. En el logaritmo se separan $\log(C_B/h)$ y $\log(2+M+\sqrt d)$. El producto de la raíz cúbica del primero por $h^{1/6}$ es acotado, y para $S=2+M+\sqrt d$ se tiene $\sqrt M\log^{1/3} S\le S^{5/6}$. Así $|\lambda(\xi)|/\sqrt h\le C_B(1+\sqrt d+M)$. Al comparar con un máximo sin inclinación y usar $|\theta|\le 2/\sqrt h$, $a\le1$, se obtiene
$$
 d\le C_B(1+\sqrt d+M)\quad\Longrightarrow\quad d\le C_B'(1+M).
$$
Resulta (4) para todos los nodos y todas esas inclinaciones con el mismo $M$. Evaluar en cada uno de los dos máximos al comparar dos parámetros da la cota de Lipschitz $A=C_B\sqrt h(1+M)$ para $N$ en el intervalo completo.

Para $T=h^{-1/2}$ y $0<b\le T$, la integral de la segunda diferencia sobre $[-T,T]$ se escribe
$$
 \int_0^b [N(T+w)-N(T-b+w)+N(-T-w)-N(-T+b-w)]\,dw
 \le 2A b^2 .
$$
El suceso $Y(\theta)\ge r$ exige $2A\ge r$ y una segunda diferencia $\ge2a$ con el $b$ elegido. Fuera de ese suceso la segunda diferencia sigue siendo no negativa. Se puede entonces multiplicar la integral por el indicador común de $2A\ge r$. Por la igualdad en ley de los diámetros para cada $\theta$ determinista y Tonelli,
$$
 2a\,\Pr\{Y(0)\ge r\}\le \frac{b^2}{T}\,\mathbb E[A\,{\bf1}_{\{2A\ge r\}}].
$$
Aquí se usa la ley marginal de cada diámetro sin condicionar en $M$. El factor $A/T$ es $C_B h(1+M)$. Cauchy–Schwarz y la cola de $M$ dan una cota $C_B\exp(-c_B(r/\sqrt h)^{3/2})$ para la esperanza truncada de $1+M$, ampliando la constante para cocientes acotados. Se conserva $b^2/(2a)=8a/r^2$. Si $b>T$, entonces $r/\sqrt h<4a\le4$ y se puede incorporar el exponencial a (2) ajustando constantes. Esto prueba (3) en todo su rango.

## 3. Paso a la norma uniforme

En cada nivel, $2^n h_n=H\le2B$ cancela el costo de la unión en (3). Para un tiempo interior, sus aproximantes diádicos izquierdos en dos niveles sucesivos coinciden o forman un intervalo del nivel fino. El de nivel cero es $s$. Al telescopar la diferencia de dos curvas y usar continuidad resulta la desigualdad para $D_z(a)$ simultánea en las curvas y tiempos. En $t$ la diferencia es cero.

Se tiene $n_0=\max(1,\lceil\log_2(H/r^2)\rceil)\le C_B\log(2/r)$. Para $n=n_0+k$, $k\ge1$, el cociente del umbral por $\sqrt{h_n}$ es al menos $c_*2^{k/4}$. Se puede tomar $0<c_*\le(2^{1/4}-1)/2$. El costo total de los niveles finos es $O_B(a/r^2)$ por la serie de §3. En los restantes, para $p>0$ la integral del mínimo se separa en $b=\sqrt{C_B a/p}$ y da $2\sqrt{C_B a p}$. Aplicada al evento $\sum_{n=1}^{n_0}V_n\ge r/2$, da $p\le C_B n_0^2 a/r^2$, también válida si $p=0$. Sumando y usando la cota trivial uno se obtiene (5). No se requiere independencia entre niveles. El control de la norma uniforme sobre las curvas de un par fijo de puntas deja fuera la elección de esas puntas con el paisaje.
