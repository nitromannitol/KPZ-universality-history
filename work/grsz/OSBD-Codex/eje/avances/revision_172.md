# Revisión adversarial de [172] · Ley empírica del campo reiniciado

**13 de diciembre de 2026. Dictamen favorable.** Revisé [172](172_ley_empirica_del_campo_reiniciado.md), versión 2c6fd0092cd4, con [170](170_copias_independientes_por_separacion_de_columnas.md), versión 418f5994f434, y [171](171_ley_empirica_puntual_en_un_solo_ambiente.md), versión e76f2baabc67. Se justifican (1)–(3) en la muestra de §1, con una única familia de relojes. Para [171] sólo hacen falta el cálculo de concentración de (5) y el procedimiento de truncar de §4, que comprobé de nuevo. Recomiendo precisar al final del enunciado qué se empareja en la versión conjunta y que se conserva el mismo $n$. Una lectura que admitiese horizontes físicos sin relación sería falsa, como se detalla en §5.

## 1. Módulo de las visitas e interpolación

Para el campo canónico de [170, (1)] se fija el apoyo de antemano. En [58, (1)] el centro es
$$
             (j-i)g(\ell_k)+b_{\ell_k}w_k(y-x).
$$
En $\mathcal D_{2B}$ las filas son $I+i+1,\ldots,I+j$, con $i=\lfloor ks\rfloor$, $j=\lfloor kt\rfloor$. Si $\rho<1/(8B)$, al sustituir una sola coordenada temporal queda una separación de al menos $3/(8B)$. En todas las cajas usadas, $m=j-i\asymp_B k$ y $\theta=V/m=\ell_k(1+O_B(k^{-1/3}))$. Se puede elegir un grado fijo suficientemente grande para abarcar todas las cajas y sus traslaciones en [169, §1], pues $\ell_k\ge n^{1-b}/2$.

Cada movimiento temporal cambia $q\le 1+k\rho$ filas en un solo extremo. Desde la caja corta se añaden filas con duración $q\ell_k$ y el incremento del centro es exactamente $qg(\ell_k)$, aun para tiempos negativos. El término de desajuste en [169, (2)] tras dividir por $s_k$ es $O_B(q/k)$, al usar la pendiente de la caja corta. Los tres errores se absorben en $C_A(\Lambda K^{-1/3}+\Lambda^{2/3}\rho^{1/3})$. Para $\rho\ge1/(8B)$ alcanza el supremo de [170, §5].

El movimiento espacial cuesta, por [169, (1)] con $H=w_k\xi$, a lo sumo $C_A(\Lambda/s_k+\sqrt{\Lambda\xi}+\xi^2)$ en unidades del campo con el apoyo efectivo. En [64, (1)] se toma precisión mayor que $b/(3(1-b))$, de modo que
$$
 |b_\theta-b_{\ell_k}|\le C_B\ell_k^{-1/2}k^{-1/3},
 \qquad \frac{2H|b_\theta-b_{\ell_k}|}{s_k}\le C'_B\xi .
$$
Como $\xi\le4B$ se obtiene (4). Los eventos de [169] ya son simultáneos en las puntas reales.

Para $z\in\mathcal D_B$ los vértices vecinos de paso $1/k$ quedan en $\mathcal D_{2B}$ cuando $k\ge4B$. Sus pesos son no negativos y suman uno. En (4) los términos con $\rho,\xi\le1/k$ están dominados por $C_A\Lambda K^{-1/3}$. Así el error de interpolación canónico tiene ese orden. Con $\Delta_A$ igual al lado derecho de (2) de [172], la comparación de [170, (4)] en el compacto mayor cuesta a lo sumo $\Delta_A$ en el punto y otro tanto en la combinación de los vértices, ajustando constantes. Es uniforme aun con perfiles distintos en esos puntos. La convención del cero en vértices inválidos define la interpolación en todo el espacio y queda inactiva en esta comparación.

## 2. Sesgo y copias independientes

Se elige $\nu>\max(1,b/(1-b))$ para aplicar [87, (1)] con $K$ allí igual a $k$ y $\ell$ allí igual a $\ell_k$. Con su exponente $\epsilon$ se tiene $\mathcal D_B\subset\mathcal D_{k^\epsilon}$ para $n$ grande. Para cada origen entero determinista se usa invariancia por traslación y se compara en esperanza con costo
$$
 C\big(k^{-4\epsilon}+k^{-100\epsilon}
                 +\Lambda K^{-1/3}+n^{-A_*}\big),
 \qquad A_*>A+3.
$$
Se intersectan el acierto de [87] y el del módulo canónico de §1 en ese acoplamiento. En su complemento el costo es a lo sumo dos. Así sirve cualquier $0<\zeta_0<\min(4a\epsilon,a/3)$ en (5). Se acopla cada marginal con un paisaje sólo para esta estimación. La cola de [87] no se suma sobre todas las muestras.

En [170, (2)] el cociente $S_0/K^{2/3}$ es al menos $\Lambda^{7/3}$ y $S_J\le 2L/\Lambda\le K$ eventualmente. El error de [170, (3)] en cada vértice pertinente es a lo sumo $C_A\Lambda^{7/9}(2^j\Lambda^{7/3})^{-1/3}=C_A2^{-j/3}$. Esto da (6) por convexidad y Lipschitz. Cada $Z_{k,j}$ usa una lista finita de vértices sobre el compacto y es una función medible del sistema correspondiente de relojes incluso fuera del acierto.

Con origen, intervalo y demás parámetros discretos fijados, la separación entre índices de una clase módulo $S_j$ permite tomar $S_*=S_j$ en [170, §2]. Son independientes entre índices los vectores completos hasta $j$. Dentro de cada vector la igualdad de leyes marginales con el campo canónico asegura que cada diferencia consecutiva tiene media cero. No se condiciona en (6), ni se necesita independencia entre escalas o clases.

## 3. Concentración y paso a las selecciones

Cada clase contiene al menos $\lfloor L/S_j\rfloor\ge L/(2S_j)\ge \Lambda Q_f2^{-j}/4$ términos, ya que $L/S_j\ge\Lambda/2$. La proyección de cada diferencia al intervalo de radio $3C_A2^{-j/3}$ la conserva en el acierto por $1+2^{1/3}<3$. La media cambia a lo sumo en dos veces la probabilidad de fallo $O(n^{-A_*})$. El centrado deja módulo a lo sumo $6C_A2^{-j/3}$, y en la escala inicial basta dos. La proyección se hace índice por índice y conserva la independencia indicada.

Para $m$ términos independientes centrados de módulo $\le M$ se tiene $\mathbb E e^{tX}\le e^{Ct^2M^2}$ si $|t|M\le1$. Multiplicar y tomar $t=\min(1,\sqrt{x/m})/M$ para ambos signos da [171, (5)] con $v=M^2$. Con $x=C'_A\Lambda$ alcanza una unión sobre $O(n^{2P+4b}\log n)$ opciones de origen entero, $K$, intervalos, niveles y residuos. Los promedios por clase se ponderan por el número de términos. Al sumar niveles los errores quedan dominados por
$$
 C_A\big(Q_f^{-1/2}2^{J/6}+Q_f^{-1}2^{2J/3}
                       +(1+J)n^{-A_*}\big)=O_A(Q_f^{-1/3}).
$$
Además $2^{-J/3}\le 2^{1/3}Q_f^{-1/3}$, incluso con $J=0$. Se recuperan los promedios canónicos por (6) y (5). El cambio a $\widehat Y'_k$ cuesta $O(\Delta_A)$ por comparación en los vértices. Se obtiene la elección de $\zeta$ de [172, §3].

Para retirar las copias basta imponer en los originales las cotas para los promedios canónicos de la prueba fija y los eventos simultáneos de §1 y [170, §5]. La preimagen contiene el acierto en la extensión. Esos eventos se toman medibles en la completación como en [58, §5] y [87, §5]. Se evitan supremos de pruebas sobre selectores arbitrarios. La elección por los relojes de una ventana o un origen común ocurre después de este control simultáneo. Los datos continuos y los perfiles se incorporan por la comparación en los originales. Esta prueba da (1) para $F$ fija, sin tasa simultánea sobre todas las funciones de Lipschitz.

## 4. Paso a la ley de funciones

Los compactos de índice entero son crecientes y sus interiores agotan $U_*$. La compatibilidad es cerrada en el producto numerable de los espacios separables completos de restricciones. Cada intersección finita de condiciones abiertas de restricción se puede leer en el mayor compacto, de modo que las bolas descritas en [172, §4] forman una base. Cada máximo finito de las funciones de bola tiene constante de Lipschitz a lo sumo el mayor $j$ involucrado, en el compacto mayor. Así se usa una familia numerable de pruebas normalizadas.

Borel–Cantelli con $A>1$ para esa familia y para las comparaciones en cada compacto entero proporciona un solo evento en los mismos relojes para todo $n$ suficientemente grande por prueba. En él, para cada abierto, se enumeran las bolas contenidas en él con todos los $j$ y se toman los máximos finitos sucesivos. El límite inferior de la masa de ese abierto domina la integral límite de cada máximo y por tanto la masa del abierto bajo la ley del paisaje. Esto da (3) por el criterio de los abiertos a lo largo de toda sucesión $Q_f\to\infty$. Una violación de la uniformidad en cualquier métrica de convergencia débil daría una sucesión contradictoria. Para selecciones medibles la interpolación es una variable en $C(U_*)$ por sus evaluaciones numerables.

## 5. Unidades, mallas y ley conjunta

En una realización del evento anterior, para cualquier sucesión admisible la familia de medidas canónicas es tensa por convergencia débil en un espacio polaco. Un compacto de funciones que contiene fracción $\ge1-\delta$ de cada muestra da acotación y equicontinuidad en $\mathcal D_{2B}$. Para OSBD sean $w'_k,s'_k$ las unidades nominales con $\ell'_k=T/k$. En [59, (1)] se reemplazan $x,y$ por $(\tau/w'_k)x,(\tau/w'_k)y$ y se multiplica la altura nominal centrada por $s'_k/\sigma$. Coinciden exactamente tiempos, centro y columnas al mantener las mismas perturbaciones, inclusiones y perfil en cada evaluación.

Si los pasos de malla y errores relativos máximos en la muestra tienden a cero, todos los vértices así movidos desde $\mathcal D_B$ están en $\mathcal D_{2B}$ y distan $o(1)$ del punto. El campo nominal crudo allí es uniformemente próximo al canónico interpolado por §1 y [170, (4)]. La equicontinuidad y acotación en el compacto de funciones dan error $o(1)$ para la fracción retenida, incluso si el paso decrece demasiado despacio para usar directamente (4) de [172]. Para los demás índices se usa la métrica acotada. Truncando la suma de compactos y enviando $\delta$ a cero queda distancia media nula en el límite. Esto justifica la extensión cualitativa a lo largo de cada sucesión con los máximos indicados.

En la última frase de [172, §1] conviene escribir explícitamente, para $d$ fijo y **la misma muestra de un mismo $n$ y origen**,
$$
 \frac1L\sum_{k\in I_0}
   \delta_{(\widehat Y'_{k,1},\ldots,\widehat Y'_{k,d})}
   \ \Longrightarrow\ \operatorname{Ley}(\mathcal L,\ldots,\mathcal L)
                      \quad\text{en } C(U_*)^d .
$$
Cada componente se compara con el mismo campo canónico del índice $k$. La suma de sus distancias medias al canónico tiende a cero y la aplicación diagonal es continua.

La condición de tiempo común de [171, §1], conservada al iniciar [172], es importante para interpretar el alcance. Si sólo se igualaran índices y origen, con horizontes $n$ y $3n$, se podrían tomar $K=\lfloor n^{(a+b)/2}\rfloor$, $I_0=[K,2K]\cap\mathbb Z$, visitas canónicas desde el origen cero y el vértice $z=(0,1;0,2)$. Las dos evaluaciones usan tiempos disjuntos $[n,2n]$ y $[3n,6n]$, y son independientes para cada $k$. Por [87, (1)] sus marginales tienden uniformemente a Tracy–Widom GUE. El promedio de la prueba $\min(1,|g_1(z)-g_2(z)|)$ tendría esperanza con límite estrictamente positivo, incompatible con un límite diagonal casi seguro por convergencia acotada. Esta objeción afecta sólo esa lectura más amplia.
