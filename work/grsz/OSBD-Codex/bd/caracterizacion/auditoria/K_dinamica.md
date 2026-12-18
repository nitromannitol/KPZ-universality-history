# Dictamen K sobre el intervalo inicial y el tiempo de partida

16 de diciembre de 2026, Santiago. Revisión de las versiones del 15 de diciembre de `13_sparse.tex` y `14_time.tex`, con los insumos de `10_current.tex` y `11_separation.tex`.

**Dictamen.** Las dos demostraciones se sostienen con las precisiones de alcance que siguen. Usé las tres hipótesis del [Teorema 1.1 de Dauvergne y Zhang, v3, p. 4](https://arxiv.org/pdf/2412.13032v3#page=4). No usé la conclusión de ese teorema, la composición del candidato ni el Lema 3.2. El resultado para fuentes separadas no identifica la ley de la columna. Al final pruebo una cota inferior para el costo de discretizar el máximo de referencia.

## 1. Reemplazo simultáneo

La comparación hacia adelante de la primera sección vale para una lista de observaciones de **un mismo perfil**. Su demostración usa el orden punto a punto dado el perfil previo y la ley de una fila a dos tiempos. Esto da las pruebas crecientes conjuntas que se necesitan aquí. Una desigualdad sólo para probabilidades de ortantes inferiores no bastaría. Las diferencias corregidas en la columna se controlan por orden convexo, a partir de dos picos, y por la cota espacial de [Dauvergne, Ortmann y Virág, Lema 10.4 y (104)](https://arxiv.org/pdf/1812.00309#page=56). Por continuidad espacial se admiten los sitios reales. La independencia de las hojas sucesivas se conserva porque la extensión se obtiene de cada hoja por separado.

* El centro correcto es \(z_i=(w x_i+h y)/d\). Las dos parábolas suman \(-(x_i-y)^2/d-(1/h+1/w)(z-z_i)^2\). Para \(z=z_i+h^{2/3}q\) los incrementos de las dos partes corregidas, divididos por \(h^{1/3}\), tienen escala subgaussiana \(C\sqrt{|q-q'|}\), uniforme incluso en \(w/h\). Integrar la cola del supremo en \([-2m,2m]\) por encima de \(m^2\) cuesta a lo sumo \(C\sqrt m\,e^{-cm^3}\). La suma diádica desde \(R/8\) da el error anunciado.
* Se fija \(a_1\) y se resuelve una ecuación lineal para cada altura sucesiva. Si \(n=|i-j|\), el margen en \(I_i\) es por lo menos
  \[
  \frac{2\ell^2}{h}\sum_{r=0}^{n-1}(1/8+r/2)
  \ \ge\ \frac{n^2\ell^2}{4h}.
  \]
  El argumento también vale con separaciones desiguales.
* Condicionando en \(G\) se conserva la ley de cada hoja corta. El máximo en cada intervalo es una función creciente del mismo perfil auxiliar observado en la unión de todas las mallas. Por continuidad se pasa al supremo en cada intervalo. Así \(U^M\le_{\rm st}V^{\mathcal L}\) y \(U^{\mathcal L}\le V^{\mathcal L}\). Cada \(U_i^M\) tiene la ley de \(U_i^{\mathcal L}\) incluso dado \(G\). Para una prueba \(F\) de constante uno en \(\ell^1\), las dos funciones \(\sum_i u_i\pm F(u)\) son crecientes. Aplicarlas y triangular a través de \(V^{\mathcal L}\) da exactamente el factor dos. Basta truncar las pruebas y usar integrabilidad.
* Al comparar competidores en el mismo \(z\), se cancela \(G(z)\). En unidades de altura \(h^{1/3}\), el margen \(n^2 R^2/4\) produce una cola integrada \(\le C(1+R)e^{-cn^3R^3}\) por el cubrimiento del intervalo y la cola de una fila. Hay a lo sumo dos competidores por \(n\). La suma absorbe \(1+R\) reduciendo \(c\), con costo total lineal en \(k\).

La prueba final \(u\mapsto\max_i(f(x_i)+u_i)\) sí admite los niveles originales. El paso a la desigualdad del defecto usa sólo la superaditividad de \(M\) y la composición de \(\mathcal L\). La expectativa del defecto en el segundo intervalo se calcula con campos frescos. Para un pico la igualdad marginal elimina el error de reemplazo, sin eliminar la posible holgura de superaditividad.

## 2. Límites laterales y variación

El signo correcto es \(X_v-X_u\le -N_{u,v}\). Para pasar de extremos diádicos a racionales se agregan los dos trozos **interiores** del intervalo. Sus valores de \(N\) tienden a cero por las colas y la numerabilidad. La cota unilateral basta para la acotación local, subdividiendo en tramos menores que uno, y excluye oscilaciones persistentes a cada lado. Al tomar límites se obtiene \(X_{u-}\ge X_u\ge X_{u+}\) en los tiempos originales.

Como \(\mathbb E\xi<0\), la media de \(X_u-X_v\) es no positiva. Su parte negativa está acotada por \(N_{u,v}^-\). La estimación en \(L^1\) y Fatou identifican los límites a cada tiempo determinista, simultáneamente en los racionales. Conviene formular la unicidad para la extensión en **todo** \((-\infty,t)\) y después restringir a compactos. Si se considerasen sólo los datos racionales de un compacto aislado con extremo derecho irracional, la continuidad derecha no determinaría el valor en ese extremo. La prueba ya trabaja en un compacto mayor.

La comparación con los dos extremos \(u\pm2^{-j}\) se usa en coronas \(2^{-j-1}<|v-u|\le2^{-j}\), una vez por cada exponente racional menor que \(1/3\). Para la cota opuesta los intervalos \([l_j,r_j]\) tienen interiores disjuntos y extremos diádicos deterministas al fijar \(u\). Toda subfamilia finita se completa a una partición racional. Los \(N\) normalizados son independientes, sin pedir independencia de incrementos de \(X\). La elección de los extremos es una función medible de \(u\) con valores numerables. Por eso Fubini da el mismo límite superior infinito para casi todo \(u\) en una sola realización.

Si la variación cúbica fuerte fuese finita, la superaditividad al concatenar particiones daría \(|X_{r_j}-X_{l_j}|^3\le V(u+2^{-j})-V(u)\). En un punto de derivabilidad finita de \(V\) el lado derecho es \(O(2^{-j})\), contradicción. Para \(p>3\) el recuento de bajadas se obtiene sumando los incrementos en los huecos y aplicando concavidad. Al dividir por \(n^{1-\alpha}\) resulta \(n^\alpha b\le C\) para \(n\ge1\). La suma por tamaños converge para \(p>1/\alpha\). Los cuantificadores son correctos para cada recta fija. La continuidad en tiempos deterministas no descarta saltos en tiempos aleatorios.

## 3. Complemento sobre el costo de malla

**Cota independiente para la referencia.** Sean \(a<t\), \(y\) fijo, \(f\) una lista fija de \(k\ge1\) picos y \(u\) en un compacto interior de \((a,t)\). Defínase
\[
H_u(z)=(\mathcal L_{a,u}f)(z)+\mathcal L_{u,t}(z,y).
\]
Existen \(c,\ell_0>0\) uniformes en esos \(u\) tales que para toda malla no vacía \(\Gamma\subset\mathbb R\) determinista de separación mínima al menos \(\ell\), con \(0<\ell\le\ell_0\),
\[
\mathbb E\left[\sup_{\mathbb R}H_u-\sup_{\Gamma}H_u\right]\ge c\sqrt\ell .
\]
Vale también para una malla independiente de ambas hojas, por condicionamiento.

**Prueba.** Para un browniano \(W\) de tasa cuatro en \([0,T]\), sea \(S=\max W\). Por reflexión y por independencia de los incrementos a ambos lados de \(r\),
\[
\mathbb P(S-W(r)\le b\sqrt\ell)
\le C\min(1,b\sqrt{\ell/r})\min(1,b\sqrt{\ell/(T-r)}),
\]
con factor uno cuando el denominador se anula. Para \(\ell\le T/4\), el primer sitio de la mitad izquierda cuesta a lo sumo \(C b\sqrt{\ell/T}\). Los sucesivos, a distancia al menos \(j\ell\) del extremo, cuestan a lo sumo \(Cb^2\sqrt{\ell/T}\,j^{-1/2}\) cada uno. Sumando hasta \(T/\ell\) y reflejando la mitad derecha se obtiene
\[
\mathbb P\left(S-\sup_{\Gamma\cap[0,T]} W\le b\sqrt\ell\right)
\le C(b^2+b\sqrt{\ell/T}).
\]

Fijemos \(I=[-A,A]\). Para un pico \(x_i\), la suma
\[
H_{u,i}(z)=f(x_i)+\mathcal L_{a,u}(x_i,z)+\mathcal L_{u,t}(z,y)
\]
es, salvo constantes, la suma de dos procesos Airy parabólicos independientes trasladados y reescalados, el segundo con el argumento reflejado por [Dauvergne, Ortmann y Virág, Lema 10.2](https://arxiv.org/pdf/1812.00309#page=54). En un compacto fijo que contenga todas las coordenadas reescaladas de \(I\), las dos curvas ancladas en su extremo izquierdo tienen ley conjunta absolutamente continua respecto de dos brownianos independientes de tasa dos. Esto se sigue de [Corwin y Hammond, Proposición 4.1 y prueba del Teorema 4.3](https://arxiv.org/pdf/1108.2291#page=21), incluyendo la traslación parabólica.

La continuidad absoluta es uniforme aquí porque se parte de **una misma pareja de leyes** sobre el compacto mayor. Para cada \(u\) se aplica a esa pareja la transformación determinista de restricción, reescalado, posible reflexión, suma y anclaje en \(-A\). Bajo la medida browniana siempre resulta un browniano de tasa cuatro en \(I\), pues el factor vertical al cuadrado cancela el cambio de escala horizontal. Por continuidad absoluta aplicada a las preimágenes, la probabilidad de un error en \(I\) menor o igual a \(b\sqrt\ell\) tiende a cero con \(b\), uniformemente en la malla, \(u\) y \(\ell\le A/2\). Se puede tomar el máximo sobre los \(k\) picos mediante una unión finita. En efecto, si una observación de \(H_u\) está a esa distancia del máximo, la fila que la alcanza está a lo sumo a esa distancia de su propio máximo en \(I\).

Por confinamiento parabólico, tomando \(A\) grande se tiene \(\sup_{\mathbb R\setminus I}H_u\le H_u(0)-1\) con probabilidad al menos \(3/4\), uniforme en \(u\). Basta aplicar la envolvente de la primera sección a cada fila y a la columna, pues las dos duraciones permanecen acotadas y separadas de cero. Elegimos \(b>0\) pequeño para que la probabilidad de aproximación en \(I\) sea menor que \(1/4\) y \(\ell_0\le A/2\) con \(b\sqrt{\ell_0}<1\). Con probabilidad al menos \(1/2\) el error global supera \(b\sqrt\ell\). Esto da la cota.

**Alcance para la iteración.** Con \(\ell\ge16h^{2/3}\), la pérdida de aproximar por separado este máximo es al menos de orden \(h^{1/3}\) por corte interior. En una partición uniforme, sumar esos costos para los perfiles de referencia sin discretizaciones previas diverge al menos como \(h^{-2/3}\). Esto descarta justificar la iteración cobrando en cada corte el error absoluto de esa aproximación. No es una cota inferior para la diferencia de dos errores, para una malla elegida a partir de las curvas ni para un esquema que modifique los perfiles en cortes anteriores. Una cancelación entre los dos máximos o una comparación directa sobre perfiles continuos requeriría otra prueba.
