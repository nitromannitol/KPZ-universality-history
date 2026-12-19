# I. Auditoría independiente de las particiones de la corriente

15 de diciembre de 2026, Santiago. Informe privado.

## Dictamen y alcance

La cota de particiones, el criterio de removibilidad y el criterio de promedio son válidos bajo las tres hipótesis originales del [teorema 1.1 de Dauvergne y Zhang, v3, p. 4](https://arxiv.org/pdf/2412.13032v3#page=4). No encontré un paso inválido en estas deducciones. Ninguna de las dos condiciones suficientes de los corolarios se deduce aquí de esas tres hipótesis. La ley de la columna sigue siendo el problema abierto de esta reducción.

Leí la versión inicial de `extensiones/10_current.tex` (SHA-256 abreviado `30cc7f2505c7`) y volví a comprobar la que elimina el logaritmo de la cota por duración (`5794fa65fa7e`). Las líneas de referencia corresponden a esta segunda versión, incluida por `prelandscape.tex`. Contrasté los pasos previos con `extensiones/dz_orthants.tex` y `extensiones/dz_scalar.tex`. Para la última identificación verifiqué que se cumplen los supuestos del teorema 1.1 de `sections/01_statement.tex`. La demostración interna de ese teorema separado queda fuera de esta revisión.

## 1. Qué se puede usar antes de conocer las columnas

En DZ las hojas consecutivas de una partición racional determinista son conjuntamente independientes. La ley de fila es conjunta en varios tiempos futuros desde **un** punto inicial. La desigualdad triangular es simultánea en datos racionales por numerabilidad. En particular, si \(H=M_{a,u}(0,\cdot)\) y \(Y=M_{a,v}(0,\cdot)\), la igualdad
\[
 (H,Y)\ \stackrel d=\ (H,\mathcal L'_{u,v}H)
\]
usa la composición del paisaje de referencia. En el espacio del candidato solo se emplean \(Y\ge M_{u,v}H\) y \(H\perp M_{u,v}\). No hace falta que \(M_{u,t}\) sea independiente del par de hojas que lo subdivide.

* **Orden vectorial, líneas 57–84.** Para sitios \(x_i\) y alturas \(l_i\) se puede tomar \(n\) tan grande que \(-n<\min_i l_i\). Se elige un corrimiento determinista \(c_n\) con \(\mathbb P(\sup H<c_n-n-2)>0\). En una realización baja, el máximo con las tiendas propuestas tiene holgura respecto de todas las cotas y de la segunda curva en el compacto de remuestreo. El exterior queda fijo. La realización baja solo prueba que hay un camino en el soporte condicional. La positividad proviene del [teorema 3.1 y el corolario 2.10 de Corwin y Hammond](https://arxiv.org/pdf/1108.2291v2), aplicados al puente de la línea superior. El evento final de tubos depende únicamente de \(H\). En él, \(M_{u,v}g\le Y-c_n\) para los picos \(g\). Las cotas de la referencia para \(H-c_n\) convergen uniformemente respecto de las entradas admitidas, con la hoja de referencia fija. Esto permite probar el orden para funciones crecientes continuas acotadas de toda una salida. No se infiere ese orden de una comparación de ortantes ni se lo aplica a la hoja traspuesta.
* **Continuidad, líneas 86–122.** Los dos picos absorben las correcciones parabólicas y el umbral. Restar la esperanza común de la segunda coordenada da la desigualdad de las partes positivas para todo umbral real. Las diferencias corregidas tienen media cero. El orden convexo resultante controla los momentos exponenciales de ambos signos. En [Dauvergne, Ortmann y Virág, lema 10.4 y (104)](https://arxiv.org/pdf/1812.00309v7#page=56), a tiempos iguales la escala espacial es la raíz de la distancia. Se puede usar directamente la duración uno y reescalar por \(h^{1/3}\) en altura y \(h^{2/3}\) en espacio. Las constantes son uniformes. En dimensión dos, la suma de los máximos de aristas converge en \(L^p\) para \(p>4\). La suma de los pesos de las cajas exige \(p>8\). Los órdenes menores se recuperan por monotonía de normas. La versión continua se construye como función medible de cada hoja racional, de modo que preserva la independencia y extiende la desigualdad triangular espacialmente. El control es uniforme en momentos por hoja y centro, sin tomar el supremo aleatorio sobre los tiempos.
* **Corriente y columna, líneas 124–151.** El [teorema 2.1 de Busani, Seppäläinen y Sorensen](https://arxiv.org/pdf/2203.13242v8#page=7) a deriva cero da la ley browniana de varianza dos tras sustraer la altura en cero. La media de esa altura es aditiva por composición e independencia de la referencia y homogénea de grado \(1/3\), luego es cero. No se requiere independencia entre el nivel y el perfil anclado. El mismo argumento por traslación da media cero en cualquier llegada. El ensayo diagonal da la otra desigualdad, con signo \(J=-\mathbb E(MB)\).

La continuidad funcional usada al pasar de \(J=0\) a la columna se verifica en el espacio de caminos continuos con \(f(x)/(1+|x|)\to0\) en ambos extremos. Es separable al dividir por el peso. En una bola acotada hay un mayorante lineal común y una prueba inferior en cero, de modo que la parábola confina los máximos a un compacto aleatorio común con cotas integrables. Para el soporte en el subespacio anclado, dos copias brownianas independientes en una misma bola dan una vecindad de cero mediante la diferencia dividida por \(\sqrt 2\). Trasladar por una poligonal anclada de soporte compacto cambia solo una cantidad finita de incrementos gaussianos en sus nodos y preserva los puentes condicionales. Tales poligonales son densas. Las traslaciones verticales dejan invariante la diferencia de las dos medias. Los conos truncados que decrecen a los picos recuperan así las leyes escalares y todas las funciones de distribución de la columna. La igualdad de las marginales y el orden vectorial **hacia delante** dan la igualdad de una salida completa. Al rellenar los huecos de una familia de intervalos cerrados disjuntos con una partición se obtiene la independencia requerida por el teorema de identificación separado.

## 2. Identidad, selección y cota por duración

Para \(u<v<t\) fijos y llegada \(y\) fija, escribo \(S=\mathbb E\max_z(W_M(z)+G(z))\). Por independencia de los intervalos vecinos y por elección de \(B,\mathcal L\) externos, la comparación condicionada en \(B,G\) es legítima. Se obtiene
\[
 D=-J(v,t;y)-S,\qquad Q=-J(u,t;y)-S,\qquad
 J(u,t;y)-J(v,t;y)=D-Q .
\]
Los dos términos son no negativos por argumentos distintos. Para \(D\) se usa el orden de la salida y para \(Q\) la desigualdad triangular. Al descartar \(Q\) queda una cota superior.

La simplificación en las líneas 211–238 funciona también en una malla determinista. Para cualquier conjunto fijo de prueba \(E\) que sea una malla finita no vacía o toda la recta,
\[
 \mathbb E\sup_E(W_{\mathcal L}+G)
 =\mathbb E\sup_E(B+G).
\]
Es una igualdad de esperanzas después de integrar el browniano. No es una identidad condicionada en el perfil de entrada \(B\). Para \(E=\mathbb R\), el primer maximizador \(Z_*\) de \(B+G\) es medible por continuidad y confinamiento. Es independiente de \(M_{u,v}\). En consecuencia,
\[
 D\le -\mathbb E M_{u,v}(Z_*,Z_*)=c_0(v-u)^{1/3}.
\]
La última igualdad se aplica a un sitio aleatorio independiente usando la ley diagonal, extendida a todos los sitios reales. El argumento original con el máximo de \(W_{\mathcal L}+G\) pagaba un error de selección innecesario. Usar la ley anclada antes de elegir el sitio elimina ese error. No se puede sustituir la esperanza del incremento en un sitio seleccionado mediante el propio incremento por la de un sitio fijo.

En la escala \(x=(z-y)/w^{2/3}\), el objetivo centrado y normalizado es \(A(x)-x^2\), con \(|A(x)|\le C_*(1+|x|)^{3/4}\). El término browniano se acota sumando sobre anillos diádicos, el otro mediante la envolvente. El ensayo en cero da \(R^2\le C_*((1+R)^{3/4}+1)\) para \(R=|Z_*-y|/w^{2/3}\). Esto prueba los momentos uniformes usados más adelante, también cuando \(w\) es muy pequeño.

## 3. Malla, control de la cola y exponente del promedio

El test \(\sum_i a_i-\max_i(a_i+g_i)\) es creciente coordenada a coordenada. Truncarlo antes de integrar en \(B,G\) da la desigualdad de la malla con precio \(\sum_i J(u,v;z_i)\). La sustitución browniana del primer máximo se hace después. Es crucial que los sitios aleatorios sean externos a los caminos y hojas.

Para \(K=\lfloor\lambda^{-1/2}\rfloor\), \(|m|\le K\) y \(0<\lambda<1/4\), el número \(\lambda^{-1}(1+|m|)^{-2}\) es al menos \(4/9\). El techo modifica el precio por un factor absoluto. Con un sitio uniforme por subintervalo de la caja \(m\), la esperanza de su costo total es
\[
 n_m\int_m^{m+1}J(u,v;y+w^{2/3}x)\,dx.
\]
El peso \((1+|x|)^{-2}\) es comparable en toda esa caja a \((1+|m|)^{-2}\). Por ello no aparece otro factor de \(w\).

Solo se necesita controlar la pérdida del máximo de referencia, ya que restringir el candidato a la malla disminuye el máximo que se resta. En la caja \(m\), una cota aleatoria para la pérdida tiene norma \(L^2\) a lo sumo
\[
 C\left((1+|m|)\sqrt{\lambda\log(2/\lambda)}
       +\lambda(1+|m|)^3\right).
\]
En efecto, el máximo de las aristas subgaussianas al nivel \(j\) cuesta \(C(n_m2^j)^{-1/2}\sqrt{\log(2+n_m2^j)}\), sumable en \(j\), sin independencia de las aristas. El segundo sumando viene de la parábola. Esta cota se multiplica por la raíz de la probabilidad de que \(Z_*\) normalizado caiga en la caja. Cauchy–Schwarz y un momento de \(R\) de orden mayor que ocho bastan para sumar sobre \(m\). Fuera de la región cubierta se compara con un sitio de la caja cero y se usa \(R\ge K\). La pérdida esperada exterior es \(O_p(\lambda^{p/4})\) para cualquier orden fijo \(p\), donde la constante depende de \(p\). Reponer la unidad \(w^{1/3}\) da la función \(F\) enunciada. La suma telescópica solo compara esperanzas de pasos aislados.

En la partición uniforme, \(\lambda=b/(n^2\log n)\) da \(n\sqrt{\lambda\log(2/\lambda)}\to\sqrt{2b}\). El último trozo tiene costo \(O(n^{-1/3})\). Si el defecto global vale \(\delta>0\), se fija primero \(b\) pequeño y luego \(n\) grande para que la suma de ambos errores sea menor que \(\delta/2\). Resta \(\sum_j a_j\ge c/(n^2\log n)\), exactamente la tasa anunciada tras dividir por \(n\). La afirmación es puntual en la terna fija, no uniforme en ternas con defecto que tienda a cero.

## 4. Removibilidad y precisión de la conclusión

La condición de que todas las llegadas tengan corriente cero se conserva al concatenar piezas buenas. Las brechas cerradas de longitud positiva entre componentes de un recubrimiento abierto finito de \(\Sigma\cap[s,t]\) también evitan \(\Sigma\) en sus extremos. Un número de Lebesgue para un subrecubrimiento por intervalos regulares permite subdividirlas racionalmente. La fusión y el recorte de los intervalos del recubrimiento solo reducen la suma de raíces cúbicas. El último trozo se controla por la diagonal si hace falta.

De hecho, con la convención de contenido de Hausdorff que cobra el diámetro elevado a \(1/3\), el argumento da la cota cuantitativa
\[
 J(s,t;y)\ \le\ c_0\,\mathcal H^{1/3}_\infty(\Sigma\cap[s,t]).
\]
Para conservar la constante se agranda cada elemento de una cubierta a un intervalo abierto racional con sobrecosto arbitrariamente pequeño y sumable, incluidos los conjuntos de diámetro cero. Se pasa a una subcubierta finita y se usa la cota exacta de duración en cada pieza cubierta. El criterio de medida nula sigue inmediatamente.

## 5. Dos controles adicionales

### Cuándo puede desaparecer la holgura

Para cada \(u<v<t,y\) la siguiente equivalencia es una consecuencia adicional de las hipótesis.
\[
 Q_{u,v}=0\quad\Longleftrightarrow\quad J(v,t;y)=0.
\]
En efecto, sean \(C(x)=M_{u,t}(x,y)\) y \(T(x)=\sup_z(M_{u,v}(x,z)+G(z))\). Ambos son continuos por confinamiento local uniforme en \(x\), y \(T\le C\). Si \(Q=0\), para casi todas las hojas los dos supremos contra una entrada browniana coinciden casi seguramente en esa entrada. Los dos funcionales son continuos en la norma ponderada, por el mayorante cuadrático común de \(C\) y el ensayo finito en cero. El soporte pleno y las traslaciones verticales extienden la igualdad a entradas sublineales y, por aproximación, a un pico en cero. Se obtiene \(M_{u,t}(0,y)=T(0)\) casi seguramente. El argumento del tubo para la fila \(M_{u,v}(0,\cdot)\), ahora con igualdad en lugar de desigualdad, identifica la columna \(G\) por pruebas de picos. Este es exactamente el contacto de la proposición escalar (i). Para \(y\) real la identidad de fila con dos tiempos se extiende por continuidad desde las llegadas racionales.

Recíprocamente, con \(G\) de ley correcta, la independencia respecto de cada fila anterior y la composición de la referencia dan \(T(x)\stackrel d=C(x)\) para cada \(x\) racional. El orden fuerza igualdad simultánea en los racionales, y la continuidad concluye. En particular, si \([u,v]\) es bueno y \(J(v,t;y)>0\), entonces \(D=0\) y \(J(u,t;y)<J(v,t;y)\).

### Las desigualdades escalares admiten defectos en dimensión crítica

Sea \(\mu\) la probabilidad del Cantor de dos copias extremas de razón \(1/8\) en \([0,1]\), de soporte \(K\). Cada intervalo básico de nivel \(k\) tiene longitud \(8^{-k}\) y masa \(2^{-k}\). Si \(8^{-(k+1)}<|I|\le 8^{-k}\), \(I\) encuentra a lo sumo dos intervalos de nivel \(k\). Así \(\mu(I)\le4|I|^{1/3}\). Las cubiertas por niveles y la cota de masa implican \(0<\mathcal H^{1/3}(K)<\infty\).

Se tiene \(c_0>0\) porque, en la referencia a duración uno, añadir el sitio inicial \(1\) al ensayo en cero mejora estrictamente su esperanza. Condicionalmente en la hoja, \(B(1)\) es una gaussiana independiente no degenerada y la diferencia de alturas que debe superar es finita. El máximo sobre todos los sitios tiene media cero.

Para \(0<\kappa<c_0/4\) considérese el modelo puramente escalar
\[
 j(s,t;y)=\kappa\int_{(s,t)} e^{-(r-s)}\,\mu(dr),\qquad
 d_{u,v}=j(u,v;y),\qquad
 q_{u,v}=(1-e^{-(v-u)})j(v,t;y).
\]
La medida carece de átomos. Por separación de la integral se cumple \(j(u,t;y)-j(v,t;y)=d_{u,v}-q_{u,v}\), con \(q=0\) exactamente cuando se anula la corriente futura. La diagonal y la cota de duración valen por la cota de masa. Como la función no depende de la llegada, \(a=2j(u,v;y)\) y \(F(a,w)\ge4a\). El conjunto singular definido por las piezas buenas es exactamente \(K\). Este ejemplo satisface las restricciones escalares y tiene defecto positivo. **No construye un pre-paisaje**. Muestra por qué para tratar medida crítica finita positiva o concluir la ley de columnas sin hipótesis adicionales se requiere información que no está contenida en estas desigualdades.
