# Columna y variación cerca del máximo sin cambiar de precio

**15 de diciembre de 2026. Objetivo B.** Usamos [393] en un paso interior con $x_1\le\cdots\le x_k$. Para $C_0>0$ fijo sea $\mathcal B$ el evento de que en algún intervalo cerrado $I\subset[-2L,2L]$ de longitud a lo sumo $C_0 r_0$ se tenga
$$
       \Delta_I(H_k-H_1)>0,\qquad
       \sup_I(H_i+G_i)\ge m_i-10\beta
                                 \quad\text{para algún }i\le k .
$$
Aquí $\Delta_I$ es el incremento de izquierda a derecha. Para $\epsilon$ suficientemente pequeño y $A_*$ suficientemente grande hay un mayorante medible de este evento de probabilidad a lo sumo
$$
                       C v^C r_0^{0.55}+\mathcal E_* .              \tag{1}
$$
La potencia de $v$ se puede tomar fija antes de elegir $\epsilon$. El evento se cobra sin decidir ninguna lista de [396].

## 1. Acoplar una columna

Sea $w=1-t\ge\gamma$. Para cada $i$ por separado se puede acoplar la columna $G_i$ con una columna $G^R$ de $R_{t,1}(\cdot;y_i)$, manteniendo al par independiente del pasado, de manera que
$$
         \sup_{|u|\le3L}|G_i(u)-G^R(u)|\le C b^3                    \tag{2}
$$
salvo $\mathcal E_*$. Se puede usar $G_i$ crudo en el acierto. El exponente $A_*$ para cada orden de precisión se fija después del $a_1$ de [396]. Éste se obtuvo sin usar (1).

En las unidades de la losa, $S=wK$ y la fase es $\theta'=\{\theta+Kt\}$. La columna se lee en posiciones $u/w^{2/3}$ con destino $y_i/w^{2/3}$ en radio $4v^{734}$. Aplicamos en ambos campos la inversión de tiempo y de filas de [386, §2]. Para OSBD, si $i',j'$ son las filas correspondientes,
$$
 \max\{H(i',j'),H(i',j'-1)\}
                  =\max\{H'(-j',-i'),H'(-j',-i'-1)\}
$$
por [288, §2], también con piso. La separación $j'>i'+1$ se cumple aumentando $A_*$. El centro de las primeras alternativas es idéntico y la corrección en la segunda es a lo sumo $C S^{-1/3}$ tras normalizar, por [381, (1)–(2)]. La fase $\{-\theta'-S\}$ en la orientación reflejada da a argumentos $(-y_i,-u)/w^{2/3}$ las primeras filas del segundo máximo, salvo una traslación común y a lo sumo un vecino por extremo. Por [383, (1)–(2)] con exponente auxiliar $1/1000$, la norma fija de la diferencia entre la columna con piso y la fila reflejada, uniformemente en la ventana, está acotada por
$$
      C v^C (S^{-0.999/3}+S^{-1/3}+S^{-2/3}).
$$
Se usaron desplazamientos de hasta $3/(\omega S^{2/3})$ y la derivada de la forma en esa ventana. La cota es en unidades de losa, con factor adicional $w^{1/3}\le1$ al volver. Así el costo es $\le b^3$ salvo $\mathcal E_*$ al aumentar $A_*$. El acceso simultáneo se paga por [383]. Para el paisaje la ley se invierte exactamente por la simetría citada en [386, §2].

Tomamos una malla determinista en $[-3L,3L]$ de paso $\le b^8$ con extremos y $\le b^{-10}$ puntos. A las posiciones correspondientes de la fila reflejada aplicamos [396, (1)] con $u$ de esa nota igual a $b^{-D}$, $D>10$ suficientemente grande según la precisión requerida, y $S\ge b^{-Da_1}$. Existe un acoplamiento con costo esperado $\le C b^D$ en la distancia de supremo truncada a uno. En efecto las funciones 1-Lipschitz para esta distancia, ancladas en cero, se admiten en la comparación por dualidad de transporte en dimensión finita. Se levantan las leyes completas por desintegración en el vector finito. El error supera $b^3$ con probabilidad $\le C b^{D-3}$. En la malla original y entre nodos en las coordenadas totales usamos [393, (3)] para paso mínimo $b^8$ en la columna física y la de referencia. El costo $C v^C b^{8\cdot0.4995}$ es $\le b^3$ con la elección indicada de $\epsilon$. Esto da (2). Los relojes de la losa se pueden tomar como procesos puntuales locales en filas numerables y el paisaje en el espacio continuo de compactos. Es suficiente construir cada acoplamiento por separado y tomar el producto con el pasado.

La idea de partir de un origen y recién después invertir es la de N350 §1 de [393, §1], verificada en LW4, con el paso (2) aquí en toda la ventana.

## 2. Insumo de la referencia

Usamos únicamente el lema de separación de N326 §§2–5, (Celda-Airy), versión de [393, §1], con el argumento de N328 §4 de [395, §1] para (Tres). La segunda lectura N343, en la misma carpeta de la auditoría, es `lecturas/revisar_separacion_airy.md` e5124d2977ac5729 §§2–5. Se cotejaron LT1–4, LY1–4 y LW4 en `DEPENDENCIAS.md` 91d9639fcf0bcb80. Esas entradas constan verificadas al 15 de diciembre. El insumo usa sólo el paisaje ordinario y modelos auxiliares de referencia.

Precisamente sean $V\ge2$, $Q\le V^{-B_0}$, $\log(1/Q)\le V$, $4Q^{0.39}<V^{-30}$, con $B_0$ suficientemente grande fijo. Sean $s,w\in[V^{-1},1]$, posiciones deterministas en $[-V,V]$, $x_i<x_j$ y $G^R$ una columna del paisaje de duración $w$ independiente del pasado $H_i,H_j$ de duración $s$. Para $a_0$ fijo positivo,
$$
 \begin{aligned}
  \Pr\Big\{ &\Delta_{[z,z+Q]}(H_j-H_i)>0,\\
         &\sup_{|u-z|\le V^{-30}}
             (H_i(u)-H_i(z)+G^R(u)-G^R(z))\le a_0 Q^{0.49}\Big\}
              \le C V^C Q^{1.55}+O_m(V^{-m})                       \tag{3}
 \end{aligned}
$$
para cada $m>0$ fijo, con prefactor de exponente independiente de $B_0$. No se necesita separación inferior de los orígenes. Para orígenes iguales el primer evento es vacío.

Indicamos la verificación del uso de las dos ramas de la fuente. Se eligen las dos componentes de derivas $\pm V^4$ de un mismo horizonte estacionario, inicialmente independiente de las losas. La espiga auxiliar tiene origen $x_-=x_i-s^{2/3}\lceil V^6/s^{2/3}\rceil$ a distancia entre $V^6$ y $V^6+1$ a la izquierda de $x_i$. En los controles de N326 §3.1 sus incrementos acotan los de las espigas en la ventana pertinente. Con $A_0=Q^{0.49}$, $\delta=Q^{0.39}$, en la coincidencia del perfil inferior con $H_i$ en incrementos en $[z-\delta,z]$, (Coincidencia) de N326 §3.2 paga
$$
       C V^C (A_0/\sqrt\delta)^3 A_0\sqrt\delta=C V^C Q^{1.57}
$$
más el fallo arbitrario. Se usa el perfil superior también en el tramo restante a la izquierda, tras soltar el récord antes de $z-\delta$. El ancla se mantiene en $z$ al liberar los dos puentes de la columna independiente.

En la otra rama quedan dos incrementos estrictos de diferencias entre las tres espigas. Tras invertir la hoja se aplica N328 §4 con radio corto $\delta s^{-2/3}$ y largo $\le C V^{20/3}$. El precio es $\le C V^{21}\delta^{1.49}$. Es la versión por cuadrángulos estrictos, abiertos al aproximar por la última pasada browniana, sin usar una identificación de todas las geodésicas del paisaje extendido. En N326 §§4.2 y 5, para el intervalo derecho y cada anillo izquierdo de lectura, se fijan los valores de ambas curvas en esos tramos, incluido $z$, y los exteriores. La variación tiene versión creciente en la curva libre del pasado por las dos lecturas del mismo ensamble, la prueba superior es decreciente. La asociación separa las probabilidades. En los intervalos complementarios los puentes libres dan el precio adicional $\le C V^C A_0^2$ para el contacto, con los módulos exigidos sólo en los extremos fijados. El costo de los anillos es $O(1+\log(1/Q))$. En total la potencia en esta rama es $2\cdot0.49+0.39\cdot1.49=1.5611$. Las dos ramas dan (3). Estas verificaciones de los parámetros no requieren regularidad o coincidencia de perfiles estacionarios en OSBD.

## 3. Reunir las celdas

Cubrimos los posibles intervalos por $O(1+L/r_0)$ intervalos de ancho $Q=(C_0+2)r_0$ y paso $r_0$, de manera que cada uno de los originales quede contenido en alguno de los nuevos. Por cruce las diferencias $H_k-H_i$ y $H_i-H_1$ son no decrecientes. Si varía $H_k-H_1$ en la celda mayor, al menos una de esas dos tiene incremento positivo. En el primer caso tomamos $z$ el extremo izquierdo de la celda, en el segundo su extremo derecho. Por [393, (3)] con fallo $\mathcal E_*$, la condición de aproximación a $m_i$ dentro del intervalo implica
$$
                       H_i(z)+G_i(z)\ge m_i-11\beta .
$$
Esta unión de pruebas en celdas fijas junto con los fallos es un mayorante medible. El costo de (2) para cada columna se puede pagar antes de unir sobre sus celdas. Con esa sustitución se obtiene la prueba superior de (3) porque
$$
          11\beta+C b^3\le C Q^{0.49},\qquad
                 0.485>0.974\cdot0.49 .
$$
El segundo caso se refleja espacialmente en las dos losas de referencia. El origen $i$ es entonces el menor de los dos y el incremento positivo tiene el signo de (3). La reflexión se hace después de sustituir la columna.

Los parámetros de [393, (1)] dan $s,w\ge v^{-200}$, abscisas de módulo $\le3L$ y $V=v^{610}$. Se cumplen las tres restricciones de (3) para $\epsilon$ suficientemente pequeño fijo y $b$ suficientemente pequeño. El sumando $O_m(V^{-m})$ sigue siendo arbitrario en $b$ eligiendo $m$ después de $\epsilon$ y de las precisiones necesarias. Sumamos (3) sobre las celdas, los $k\le v$ índices y ambas comparaciones. Se obtiene (1) sin condicionar en los datos que fijan la búsqueda. $\square$
