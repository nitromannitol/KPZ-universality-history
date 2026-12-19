# Transporte de niveles en el paisaje dirigido

## 1. Un entorno invariante de la interfaz

Esta demostración es puramente continua. Para $l\ge0$ tomemos $P=(P_1,P_2)=\mathcal P_l$ de [DosMitades](../unidades/palm_browniano.md) y un paisaje independiente. Sean
$$
     P_{i,t}(y)=\sup_x(P_i(x)+\mathcal L(x,0;y,t))
                                     \qquad(i=1,2,\ t>0).
$$
En $t=0$ usamos las dos entradas. Sea $\mathcal I_l(t)$ la interfaz con entrada $\max(P_1,P_2)$ desde cero y
$$
                     K_l(t)=\max_{i=1,2}P_{i,t}(\mathcal I_l(t)).
$$
A cada tiempo determinista $t\ge0$, casi seguramente
$$
 \begin{gathered}
      P_{1,t}(\mathcal I_l(t))=P_{2,t}(\mathcal I_l(t))=K_l(t),\\
   \big(P_{i,t}(\mathcal I_l(t)+\cdot)-K_l(t)\big)_{i=1,2}
                              \ \stackrel{\rm ley}=\ \mathcal P_l .
 \end{gathered}
 \tag{EntornoInterfaz}
$$
Además la pareja de trayectorias $(\mathcal I_l,K_l)$ tiene incrementos estacionarios. Los paisajes posteriores a cada tiempo determinista, trasladados por la posición de la interfaz, mantienen su ley y son independientes del entorno actual. Este último enunciado usa independencia de incrementos del paisaje y su invariancia por traslación. No afirma independencia del entorno actual y la historia de la interfaz.

## 2. Etiquetar los niveles ordinarios

Para $l>0$ partimos del par ordinario $(L_0,U_0)$ del horizonte, en índices $-l/2,l/2$ como en [reflejado](../unidades/reflejado.md). Usamos en su evolución $L_t,U_t$ la misma fórmula que en §1, sin reanclar. Por [Busani, Seppäläinen y Sorensen, teorema 2.1](https://arxiv.org/pdf/2203.13242#page=7), la pareja reanclada en cero en cada tiempo determinista tiene la ley inicial. En particular
$$
                  D_t(x)=U_t(x)-L_t(x)
$$
es continua no decreciente y sobreyectiva, pues $D_t(x)/x\to2l$ en ambos infinitos por las marginales brownianas con deriva. Usamos sólo una lista finita de tiempos, que puede incluir el cero. Para Lebesgue casi todo $q\in\mathbb R$ hay una única posición $x_t(q)$ donde $D_t=q$ a cada uno de esos tiempos. Las excepciones son numerables por los intervalos abiertos de constancia. Una versión medible es el inverso por izquierda.

La imagen de $dq$ por $x_t$ es $dD_t$. Por tanto para cualquier test acotado medible $\psi$ de una pareja reanclada y cualquier intervalo determinista $E$ acotado,
$$
  \mathbb E\int_{\{x_t(q)\in E\}}
          \psi(\theta_{x_t(q)} L_t,\theta_{x_t(q)} U_t)\,dq
                  =2l|E|\,\mathbb E\psi(\mathcal P_l).
 \tag{CampbellContinuo}
$$
Se aplicó (PalmBrowniano) de [Palm browniano](../unidades/palm_browniano.md), que se extiende de tests continuos en compactos por determinación de medidas finitas en $C_{\rm loc}(\mathbb R)^2$.

Fijemos $a<b$ en la lista. Para el nivel $q$ la altura combinada $H_s^q=\max(L_s+q,U_s)$ se propaga por el mismo paisaje por composición. En $a$ la entrada a la izquierda estricta de $x_a(q)$ usa $L_a+q$ estrictamente y a la derecha $U_a$ estrictamente. Las dos coinciden en $x_a(q)$. En tiempo $b$, a la izquierda de $x_b(q)$ se tiene $L_b+q>U_b$. Ningún ganador del máximo conjunto allí puede partir en $[x_a(q),\infty)$, pues entonces $U_b$ lograría el máximo. A la derecha sucede lo simétrico. En $x_b(q)$ los ganadores de $L_b+q$ y $U_b$ están respectivamente en los semiejes izquierdo y derecho cerrados desde $x_a(q)$, por el mismo argumento de estricta derrota del componente inapropiado. Todos estos máximos se alcanzan por la penalización parabólica y crecimiento lineal de las entradas en $a$. Por consiguiente la interfaz desde $x_a(q)$ a tiempo $a$ se encuentra en $x_b(q)$ a tiempo $b$, y el precio allí es
$$
                h_b(q)=L_b(x_b(q))+q=U_b(x_b(q)).
$$
El incremento de ese precio se calcula con las dos entradas reancladas por su valor común y el paisaje futuro. Esta identificación de los signos no exige unicidad simultánea de interfaces para todo nivel aleatorio.

## 3. Transportar la medida de los niveles

Consideramos en el espacio aumentado por $q$ la medida de la muestra ordinaria por $dq$. Para cada nivel hay una lista de posiciones, precios y parejas reancladas. La medida de la lista de posiciones con marcas dadas por parejas reancladas y diferencias de precios es invariante por traslación espacial común de las posiciones. En efecto al tomar como nuevo origen $r$ se traslada el paisaje, se restan los valores iniciales $L_0(r),U_0(r)$ de cada perfil correspondiente y se cambia el nivel a $q-D_0(r)$. Esto preserva las diferencias de precios, todos ellos cambiados por la misma constante $-U_0(r)$. La ley inicial se conserva por estacionariedad de incrementos de la pareja y el cambio de nivel preserva Lebesgue para cada muestra.

Para cualquier marca no negativa acotada e invariante por esa traslación, la integral con restricción $x_0(q)\in[0,1)$ coincide con la integral con restricción $x_t(q)\in[0,1)$. Basta en la primera dividir $x_t(q)$ en $[k,k+1)$, trasladar cada término por $-k$ y sumar en $k\in\mathbb Z$. Por (CampbellContinuo) ambas masas sin marca son $2l$. Con la primera restricción, tras dividir por $2l$, el entorno inicial visto desde $x_0(q)$ tiene ley $\mathcal P_l$ y el paisaje futuro trasladado tiene ley ordinaria independiente. Por §2 la evolución reanclada se lee desde estas entradas como en §1, con las posiciones relativas $x_t(q)-x_0(q)$ y los precios relativos $h_t(q)-h_0(q)$.

Para el entorno en $t$ la segunda restricción y (CampbellContinuo) dan entonces (EntornoInterfaz). Tomando como marca un test de posiciones y precios relativos desde ese $t$ en los tiempos posteriores, la segunda restricción vuelve a dar el entorno con ley $\mathcal P_l$ y el paisaje posterior independiente. Esto prueba la estacionariedad de incrementos en distribuciones finito dimensionales.

## 4. Paso al parámetro nulo

Usamos los mismos cuatro brownianos y el mismo paisaje para una sucesión $l_n\downarrow0$ y para $l=0$. Las dos entradas convergen uniformemente en compactos y están acotadas en módulo por una misma función aleatoria de crecimiento lineal. En cada lista finita de tiempos positivos y cada compacto de destinos convergen por tanto uniformemente los valores propagados de las dos componentes y los dos supremos restringidos a semiejes de la entrada combinada. Esto se sigue restringiendo los orígenes a un mismo compacto aleatorio por el [corolario 10.7 de Dauvergne, Ortmann y Virág](https://arxiv.org/pdf/1812.00309#page=59). La continuidad de la sección y la penalización cuadrática garantizan también la continuidad en el destino.

Los ceros convergen en cada tiempo de la lista por los signos estrictos a ambos lados del único cero límite, como en [empate §1](empate.md), argumento que no utiliza (CU). Así convergen los precios en ellos y los perfiles reanclados en compactos. Se deducen (EntornoInterfaz) y la estacionariedad de incrementos también para $l=0$. La continuidad de $K_l$ a tiempos positivos sigue por la misma localización en compactos de tiempos separados de cero. En cero vale también, pues para $y\to0$, $t\downarrow0$ la evolución desde cualquier entrada continua aquí usada converge a su valor inicial en cero. En efecto el piso diagonal desde $y$ y los techos con la parábola del corolario 10.7 dan error $o(1)$ en compactos de orígenes para el paisaje corregido y, fuera de ellos, permiten absorber la entrada lineal con el término $-(x-y)^2/t$. Por continuidad se extiende a toda la trayectoria lo probado en listas finitas.
