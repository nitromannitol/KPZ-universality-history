# Revisión adversarial de [171] · Ley empírica puntual en un solo ambiente

**13 de diciembre de 2026. Dictamen favorable.** Revisé [171](171_ley_empirica_puntual_en_un_solo_ambiente.md), versión e76f2baabc67, tomando como entrada [170](170_copias_independientes_por_separacion_de_columnas.md), versión 418f5994f434, §§1–3 y §5 para las alturas. Se justifican las dos tasas de [171, §1] y la convergencia casi segura con los cuantificadores indicados. No encontré una brecha que exija corrección. Detallo los puntos en los que una selección o un condicionamiento en otro orden podrían afectar la prueba.

## 1. Escalas, clases y probabilidad de fallo

Fijados los parámetros de [171, §1] y el exponente $A$, uso [170, §2] con exponente $A_*>A+3$. Sus constantes, en particular $C_0$, quedan fijas antes de tomar $n$ grande. Para $1\le Q\le 2K^{1/3}/\Lambda^2$ y $J=\lfloor\log_2\sqrt Q\rfloor$ se tiene
$$
 C_0\Lambda^{1/3}\le\Lambda\le S_0/K^{2/3},
 \qquad S_J\le 2\sqrt Q K^{2/3}\Lambda
       \le 2\sqrt 2 K^{5/6}\le K,
 \qquad 2^{-J}\le 2Q^{-1/2}.
$$
Los umbrales son uniformes porque $K\ge n^a$. En un intervalo de enteros consecutivos cada clase módulo $S_j$ tiene al menos $\lfloor L/S_j\rfloor$ elementos. Para $0\le j\le J$,
$$
 L/S_j\ge \tfrac12\Lambda Q 2^{-j}\ge \tfrac12\Lambda\sqrt Q .
$$
Luego $m\ge L/(2S_j)$ en cada clase, también en las clases que contienen los extremos y cuando $J=0$.

Para $n$ fijo hay $O(n^{2P})$ orígenes enteros, $O(n^b)$ opciones de $K$, $O(n^{2b})$ intervalos por $K$, $O(\log n)$ niveles, a lo sumo $n^b$ residuos por nivel y a lo sumo $n$ pruebas contando los cuantiles y la función fija. En [171, (5)] basta $x=C'_A\Lambda$ con $C'_A>A+2P+4b+3$. La cota se deduce del producto de las esperanzas exponenciales, pues con el $t$ allí propuesto se tiene $mt^2v\le x$ y
$$
 mt(\sqrt{vx/m}+Mx/m)\ge x .
$$
Se aplica a ambos signos. Los casos $v=0$ o $M=0$ son inmediatos. En cada nivel $x/m\le C_A2^j/Q$. El promedio sobre el intervalo es combinación convexa de los promedios por residuos con pesos $m/L$.

## 2. Independencia y sesgo de un punto

Para cada intervalo y origen deterministas, en cada clase del nivel $j$, [170, §2] da independencia entre distintos $k$ de los vectores $(Z_{k,0},\ldots,Z_{k,j})$. En efecto, las partes originales usadas a todas esas escalas en [170, §3] están en la unión de los tubos con $r>M_1K\Lambda/l_j^3$, $l_j=S_j/K^{2/3}$. La separación mínima entre centros dividida por $\ell$ satisface
$$
 \frac{rS_j}{4K}>
 \frac{M_1^{1/3}}4\Lambda^{1/3}r^{2/3},
 \qquad
 \frac{rS_j}{4K}>\frac{M_1}4\Lambda ,
$$
usando $l_j^2\le K^{2/3}$ para la segunda. Para $M_1$ grande supera la suma de los dos radios dividida por $\ell$. La independencia de las restricciones originales y los relojes privados basta incluso si se repite el mismo sistema privado en todas las escalas de un $k$. En cada $k$ la igualdad de leyes marginales con $X_k$ incluye la convención de invalidez. Las leyes pueden variar con $k$. Se usa la independencia antes de imponer [171, (3)] y sin adjuntar $X_k$ a cada vector.

Para [171, (4)] tomo el plano fijo en $I,\ldots,I+k-1$, $U'=U$, $T=n$, sin perturbaciones. Por traslación se aplica [75, (1)] con cualquier grado fijo $\nu>\max(1,b/(1-b))$, pues $\ell_k=n/k\ge n^{1-b}/2$ y $k\le2n^b$. El centro es $k g(\ell_k)$ y el divisor $s_k=\sqrt n\,k^{-1/6}$. El error al comparar con las visitas canónicas por [170, (4)] es $O_{A_*}(\Lambda/s_k)=O(\ell^{-\gamma_1})$ para todo $0<\gamma_1<1/2$. El fallo $O_{A_*}(n^{-A_*})$ cabe en $\beta=\ell^{-\gamma_1}+K^{-2/3}$. Se usa [63, (1)] con $m=\infty$ y ambos perfiles de valor cero sólo en el origen y $-\infty$ fuera. Por [59, §6] el valor tiene distribución $F_2$. La cota Lipschitz de $F_2$ da (4) por encaje en los dos sentidos. Además,
$$
 \Pr(|X_k-z|\le r)\le 2r\,\operatorname{Lip}(F_2)+2C\beta
 \qquad(r\ge0),
$$
tomando límite por la izquierda en $z-r$. Así se cubren los átomos de la altura discreta y el cero asignado en invalidez.

## 3. Dos signos y umbrales arbitrarios

En el nivel cero el centrado se hace por la media de cada $k$. El error de concentración es $O_A(Q^{-1/2})$ y el sesgo promedio es a lo sumo $C\beta$. En niveles $j\ge1$ la diferencia de indicadores tiene media exactamente cero y módulo a lo sumo uno. Si difieren, en el acierto de [171, (3)] necesariamente $|X_k-z|\le 2C_{A_*}2^{-j}$. La probabilidad marginal de esta última condición más el fallo de (3) acota el segundo momento **incondicional** por $C_A(2^{-j}+\beta)$. Esta comparación con $X_k$ sólo sirve para estimar ese momento, mientras que en (5) las variables son las diferencias de los dos indicadores de las copias.

La suma de las raíces en [171, (6)] está acotada, salvo constantes, por
$$
 JQ^{-1/2}+\sqrt\beta\,2^{J/2}Q^{-1/2}
 \le JQ^{-1/2}+\tfrac12(\beta+Q^{-1/2}).
$$
Los términos lineales suman a lo sumo $2^{J+1}/Q\le 2Q^{-1/2}$. Con $J=0$ basta el nivel inicial. Al telescopar se conserva el promedio global porque en cada nivel se emplean todos los índices de $I_0$ una vez.

La continuidad de $F_2$ permite elegir los $n-1$ cuantiles deterministas de masa $i/n$. Por monotonía y los extremos infinitos se obtiene la cota para toda la recta, con costo adicional $1/n\le K^{-2/3}$. Si $H_J$ es la distribución empírica de las copias del último nivel, [170, (3)–(4)] da simultáneamente
$$
 H_J(z-\Delta)\le \mu_{I_0}((-\infty,z])\le H_J(z+\Delta),
 \qquad \Delta=C_A(\ell^{-\gamma_1}+Q^{-1/2}).
$$
El paso a todo umbral precede a este encaje, de modo que tampoco hay que pagar por umbrales desplazados. Por Lipschitz de $F_2$ resulta [171, (1)] con $\gamma_1=\gamma$.

## 4. Prueba de Lipschitz fija

La integración de [171, §4] se puede hacer usando
$$
 f(\max(-R,\min(x,R)))=f(-R)+\int_{-R}^{R} f'(u)\mathbf 1_{\{x>u\}}\,du .
$$
Con $R=C_{A_*}\Lambda^{2/3}$ la sustitución cuesta en esperanza $O(n^{-A_*})$ para ambas leyes. Para $X_k$ se usa [167, (1)] con grado de ventana suficiente y exponente de fallo mayor que $A_* /(1-b)$. Para $\pi$ basta [87, §6] en $(0,0;0,1)$. La integral cuesta $O(R\beta)$ por (4). Se absorbe $R\ell^{-\gamma_1}$ eligiendo $\gamma<\gamma_1<1/2$ y $RK^{-2/3}$ por $Q^{-1/2}$ gracias a la cota superior de $Q$. Como control independiente, [75, (2)] con $p=1$ y el plano fijo también da el sesgo requerido al transferir por [170, (4)]. En el plano la altura ya es no negativa y en el fallo se usa $|f|\le1$.

Al proyectar cada diferencia de pruebas al intervalo de radio $3C_{A_*}2^{-j}$ se conserva la independencia por clase. Las proyecciones coinciden simultáneamente con las diferencias en el acierto de (3), pues los dos radios consecutivos suman ese tope. La media de cada proyección se aparta de cero a lo sumo en dos veces la probabilidad de fallo. El costo total $O(Jn^{-A_*})$ es despreciable. Tras centrar se duplica a lo sumo el radio y en el nivel cero basta $M=2$. La suma de los errores de (5) es de orden
$$
 Q^{-1/2}\sum_{j=0}^{J}2^{-j/2}+(J+1)/Q=O(Q^{-1/2}).
$$
La vuelta a $X'_k$ cuesta a lo sumo $\Delta$ por Lipschitz. Queda [171, (2)] para cada $f$ fija. El evento puede depender de $f$.

## 5. Retiro de auxiliares y selección

En la extensión, las mismas cotas se deducen primero para las muestras de $X_k$ mediante (3) y el encaje anterior, ahora a distancia $O_A(Q^{-1/2})$. En los originales basta imponer las cotas canónicas en los cuantiles deterministas y en el promedio de la prueba fija, recuperando después todos los umbrales con la pérdida ya absorbible $1/n$. Se intersectan estas condiciones medibles con el acierto original de finitud y comparación de [170, §5] obtenido de [61, (1)] y [167, (1)]. La preimagen de esta intersección contiene el evento de éxito en la extensión, así que por marginalización conserva la probabilidad requerida. En ella se transfiere a todos los datos permitidos de $X'_k$ por [170, (4)]. Esta descripción evita tener que medir la proyección de un evento arbitrario o elegir perfiles medibles para aplicar la concentración.

Los intervalos, $K$ y el origen común pueden escogerse con los relojes porque se controlaron antes todas las opciones discretas. Los tiempos reales, redondeos y perfiles se incorporan por comparación simultánea. La prueba requiere el origen común en la muestra. Para $A>1$ la suma de fallos sobre enteros $n$ converge aun cuando se reutilizan los relojes. Con cualquier $\gamma$ fijo admisible los tres errores de (1) tienden a cero al crecer $n$ y $Q$. La intersección numerable indicada en [171, §1] cubre cada exponente interior fijo, con constantes que pueden depender del intervalo de exponentes elegido.
