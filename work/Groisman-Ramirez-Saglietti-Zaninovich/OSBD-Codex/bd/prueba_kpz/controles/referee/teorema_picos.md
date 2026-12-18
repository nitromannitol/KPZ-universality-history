# Dictamen matemático sobre el teorema 47.1

**Versión examinada** · `historial/identificacion_20261215_1456/BD_KPZ.tex`, en particular `sections/47_horizon.tex` y `sections/48_joint.tex`, hasta la línea 302 de esta última. Revisión independiente del 15 de diciembre de 2026.

**Veredicto favorable.** Las tres hipótesis racionales bastan para identificar la ley de todo el campo continuo. La prueba de §§47–48 se sostiene sin usar un teorema externo de caracterización. No encontré una objeción sustantiva, ni una pérdida de independencia, ni un supuesto tácito de igualdad conjunta para dos entradas en el paso corto. La aplicación posterior a deposición queda sujeta a las hipótesis aportadas por los resultados anteriores. Este dictamen no certifica por separado la prueba del teorema 46.1 ni la compacidad del modelo.

## 1. De picos racionales a una hoja de tiempo fijo

En §§47.1–47.2 la intersección numerable permite extender la desigualdad triangular por continuidad a todos los argumentos a la vez. Para la independencia se aproximan simultáneamente los tiempos de la partición, conservando el orden y compartiendo los extremos comunes. Los productos de pruebas acotadas continuas de evaluaciones finitas pasan al límite. Las evaluaciones numerables determinan las hojas continuas. El máximo de una lista finita es continuo en los valores de sus términos, así que la misma aproximación da el tercer supuesto con datos reales deterministas, siempre para **una** entrada.

Un pico da una fila. Para recuperar la columna con destino fijo \(y\), el evento

\[
  A(x_i,s;y,t)\le b_i\quad\text{para todo }i
  \quad\Longleftrightarrow\quad
  \max_i\{A(x_i,s;y,t)-b_i\}\le0
\]

da cada función de distribución conjunta sin exigir ausencia de átomos. Ante repeticiones se toma el menor umbral. La reflexión en (47.1) cambia \(y\) por \(-y\) y \(x\) por \(-x\), como requiere [Dauvergne, Ortmann y Virág, v7, lema 10.2](https://arxiv.org/pdf/1812.00309v7#page=54).

La cota de la parábola de §41 se recupera para \(A\) desde estas leyes marginales. En [DOV, lema 10.4](https://arxiv.org/pdf/1812.00309v7#page=56) el conjunto diádico restringe los tiempos y admite todas las coordenadas espaciales. Para \(0,1\) y separación espacial positiva, el término temporal desaparece y su parámetro puede hacerse infinito. La diferencia nula es trivial. Se varía una coordenada por vez y se suman las normas. El máximo de las diferencias sobre aristas de malla \(2^{-j}\) tiene norma \(L^p\) de orden \(2^{(2/p-1/2)j}\), sumable para \(p>4\). La cota puntual proviene de la ley de referencia y de [DOV, proposición 10.6](https://arxiv.org/pdf/1812.00309v7#page=58). Sumando los momentos ponderados sobre cuadrados unitarios se requiere \(p/4>2\). Esto da los controles de §41.2 de todos los órdenes, uniformes en cada elección determinista de tiempo y escala. No se necesita simetría espacial o temporal de la ley conjunta de \(A\).

Con crecimiento a lo sumo lineal de la entrada, la parábola confina el máximo uniformemente sobre compactos de destinos. Aumentar listas finitas a un conjunto denso da entonces la ley de la salida continua completa. La fórmula de supremo numerable también da medibilidad conjunta en la entrada y el núcleo, suficiente para integrar contra una entrada aleatoria independiente.

Dados \(s<r<t\) deterministas y extremos fijos, la composición usa una fila y una columna independientes, con sus leyes exactas. El supremo tiene la misma distribución que el valor directo y está por debajo de él casi seguramente. Esto implica igualdad. La localización uniforme sobre compactos permite extender la igualdad a todos los extremos para estos tiempos. Basta repetirlo para la partición finita de cualquier lista de consultas. El reescalamiento del candidato transforma las alturas de entrada por \(T^{1/3}\) al volver a la hoja original y las posiciones por \(T^{2/3}\). El argumento pide autosimilitud únicamente a la referencia.

## 2. Horizonte y ramas independientes

La recursión de [Busani, Seppäläinen y Sorensen, v8, (D.1), definición D.1 y observación D.2](https://arxiv.org/pdf/2203.13242v8#page=63) da (47.2) al expandir desde el último índice. Cada reanclaje intermedio resta una constante que desaparece al reanclar el resultado. El parámetro \(a_i/2\) produce deriva \(a_i\) y varianza dos por unidad. La consistencia de las proyecciones permite usar dos movimientos independientes aun para índices no consecutivos. El [teorema 2.1 de BSS](https://arxiv.org/pdf/2203.13242v8#page=7) se aplica por independencia del horizonte y la referencia, y da la ley conjunta tras reanclar. No identifica los niveles absolutos.

El punto delicado del lema 47.2 es qué dos cotas inferiores se pueden multiplicar. En variables reflejadas \(v_0=-z\) son

\[
 D_+(r)=Y_+(v_0-r)-Y_+(v_0),\qquad
 D_-(r)=Y_-(v_0+r)-Y_-(v_0).
\]

Por (47.4), el primer proceso depende solo de incrementos anteriores a \(v_0\) de los dos brownianos de la representación en ley. Se resta \((C_2-C_1)(v_0)\) en ambos supremos. El segundo depende solo de los incrementos posteriores del primero. Esto funciona también para \(v_0<0\). Las dos derivas en \(r\) son \(-\Lambda\). Esta independencia vale bajo la ley sin condicionar.

La desigualdad de Monge para \(M\) se obtiene intercambiando continuaciones en las trayectorias cruzadas de la aproximación browniana, con los movimientos verticales incluidos. También se encuentra directamente en [DOV, lema 9.1](https://arxiv.org/pdf/1812.00309v7#page=46) tras escalar. Para \(v\ge v_0\), usar el origen de \(Y_-(v)\) da la cota inferior y el de \(Y_+(v_0)\) da la superior. A la izquierda se invierten las funciones. La separación de los orígenes es uniforme en la ventana. En el lado incorrecto \(|b-b_*|\ge\gamma\Lambda/4\) para \(u\) grande y, con \(Z\le u\), la razón entre los errores y la pérdida cuadrática es a lo sumo \(C_\gamma u\Lambda^{-5/4}=C_\gamma u^{-14}\). Los momentos del control restante son uniformes porque se sustraen las derivas antes de acotar los brownianos.

## 3. Punto de aumento cerca de un máximo

En el lema 47.3 basta la ley de la pareja reanclada independiente de **una** columna. Las constantes de anclaje desaparecen de \(E_i\) y de la condición de variación. Para cada celda determinista \([z-q,z]\), se puede tomar el producto de la representación de la pareja y el acoplamiento de la columna. El evento cuya probabilidad se acota conserva su ley. La estimación se suma por unión, de modo que los acoplamientos pueden variar entre celdas.

La proximidad de \(E_i\) da un punto en \([z-2q,z+q]\). Con oscilaciones a lo sumo \(\alpha\), la pérdida en \(z\) es a lo sumo \(3\alpha\). Si el máximo corrido aumenta en la celda, su máximo hasta \(z\) se alcanza en ella y la segunda pérdida es a lo sumo \(2\alpha\). Las oscilaciones fallan con probabilidad rápida porque \(\alpha/\sqrt q=u^{5/2}\) y \(\Lambda q/\alpha=u^{-489}\). Para el control de la columna se usan ambos lados de (47.5).

Una vez sustituidos los incrementos de la columna por sus cotas inferiores en (47.9), se descartan todas las condiciones de éxito. Así se recuperan las seis ramas independientes bajo su ley original. Multiplicar probabilidades condicionales al éxito habría sido injustificado. Tras tomar longitud \(u^{-28}\) y factor vertical \(u^{14}\), la mayor deriva en valor absoluto es \(u^{-2}\). Con \(h=4\alpha u^{14}\) se piden dos trayectorias estrictamente ordenadas a la derecha y tres a la izquierda. El margen \(4\) absorbe las desigualdades débiles.

La densidad sin colisiones se obtiene con la reflexión al primer encuentro para derivas nulas, como en [Karlin y McGregor, teorema 1](https://msp.org/pjm/1959/9-4/pjm-v9-n4-p13-s.pdf#page=10). Para derivas distintas se usan después las densidades de los extremos y las mismas leyes de puentes. El factor de Vandermonde produce \(h\) y \(h^3\), respectivamente, con las exponenciales adicionales integrables contra las gaussianas. En suma,

\[
  h^4=4^4\lambda^2u^{72},\qquad
  O(L/q)=O(\lambda^{-1}u^7),\qquad
  O(\lambda u^{79})=O(\lambda^{0.921}).
\]

El exponente anunciado \(9/10\) deja margen. Un error de orden \(u^{-p}\) para todo \(p\) sigue siendo rápido en \(\lambda\) tras cualquier unión de tamaño polinómico, eligiendo \(p\) en consecuencia. El argumento usa que el máximo corresponde al perfil de **menor** deriva en la pareja.

## 4. Condicionamiento y perfil de mayor deriva

En §§48.1–48.4 se pueden realizar \(A,R,B\) independientes. Para el exterior \(\mathcal E=\sigma(B,R_{0,s},A_{t,1})\), ambas hojas intermedias son independientes de \(\mathcal E\), usando incrementos de intervalos consecutivos. La invariancia reanclada se aplica sin condicionar a \(R_{0,s}U\) para controlar su distribución antes de considerar el exterior. En \(s=0\) se usa directamente la representación inicial. Condicionado el exterior, \(H_i,G_i,m_i\) son datos fijos. Para cada \(i\) se identifica la ley condicional de \(V_i(P)\) por la salida completa de una entrada. Aún se desconoce la ley conjunta de \(V(P)\).

En (48.3) la penalización \((x-z)^2+(z-y_i)^2\) es coerciva en las dos variables. Tras sustraer \(H_i(0)\), probar \(x=z=0\) da la otra cota. El propio nivel \(H_i(0)\) se controla por separado con el perfil inicial y la parábola de duración \(s\). Se obtienen momentos cuartos uniformes para \(s\le t\le1-\gamma\), con \(\gamma>0\) fijo. En \(Z\le u\) la pérdida cuadrática en \(L=u^{10}\) domina los errores. La malla de (48.4) requiere \(O((L/\lambda)^2)\) cuadrados. Las cotas de momentos de todos los órdenes bastan aun con \(u=\lambda^{-1/1000}\).

En distancia \(b\lambda\) la pérdida es \(b^2\sqrt\lambda\), pues \(d=\lambda^{3/2}\). La comparación con la oferta diagonal da \(b^2\le (3+b)u\) para un maximizador. De aquí \(b=O(u)<u^3\) y el cambio de la altura es \(O(\sqrt\lambda\,u^2)<\alpha/3\). Esto cubre todos los perfiles y todos los \(|z|\le L\) a la vez.

La incompatibilidad depende solo de \(\mathcal E\). El lema 47.3 se aplica por separado a \(i,k\) sin imponer que \(z\) esté cerca del máximo de \(H_k+G_k\). Si \(z\in E_i\) y \(|x-z|\le q\), cada celda que corta el segmento tiene distancia a \(E_i\) a lo sumo \(q\) y toca \([-2L,2L]\). Los extremos comunes fuerzan una sola constante de \(H_k-H_i\) sobre ese segmento. La localización de los dos conjuntos de orígenes prueba entonces la igualdad de las correcciones en \(z\). Fuera de \(E_i\) la pérdida de \(\alpha\) supera las dos correcciones de \(\alpha/3\). En consecuencia \(V=\widetilde V\) en el evento compatible de éxito, incluso con destinos repetidos o desordenados. La fórmula (48.7) usa únicamente \(PH_k\) en todo el compacto. La igualdad de sus leyes condicionales se utiliza sin imponer el éxito de la hoja corta.

En el exterior incompatible \(J\), la identidad relevante es

\[
 \mathbb E\big[
  \mathbf1_J\psi(B)\,\partial_i\varphi(m)
  \big(V_i(A_{s,t})-V_i(R_{s,t})\big)\big]=0 .
\]

La integral se anula por condicionamiento en \(\mathcal E\) antes de introducir ningún evento de localización. Para el resto de Taylor basta la intersección con el éxito y se paga \(C_k\alpha^2\mathbb P(J)\). En el fallo, Cauchy–Schwarz y los momentos cuartos dan un error rápido. En el exterior compatible se paga únicamente la probabilidad rápida de discrepancia para las pruebas acotadas. La suma queda controlada por

\[
 O_\gamma(\lambda^{0.9+1-8/1000}+\lambda^2)
 = O_\gamma(\lambda^{1.892})
 \quad\text{por paso},\qquad
 O_\gamma(\lambda^{0.392})\quad\text{en total}.
\]

El texto redondea ambos exponentes hacia abajo. Se toma primero \(n\to\infty\) a \(\gamma\) fijo. En el intervalo restante, ambas lecturas difieren en primera norma de \(H_i(y_i)\) por \(O(\gamma^{1/3})\). Los incrementos en las unidades de esa hoja tienen deriva \(a_i\gamma^{1/3}\) y varianza dos, y son independientes de la hoja. La cota usa el ancla determinista correspondiente al destino en §41.2. Se puede enviar luego \(\gamma\) a cero. Las pruebas con \(\psi(B)\) arbitraria y las funciones características reescaladas conservan la ley conjunta con todo \(B\).

## 5. Perturbación y recuperación de todas las consultas

La prueba de §48.5 ordena los pares por el origen y permite cualquier destino asociado. En cada fila el cambio \(\phi_j-\phi_j(0)\) es lineal por tramos con derivada de soporte acotado. En la partición que contiene cero y los extremos de esos tramos, los incrementos gaussianos independientes cambian de medias y conservan varianzas positivas después de eliminar extremos duplicados. Los puentes y los incrementos exteriores preservan su ley. Para \(W\) fijo esto justifica ponderar la ley conjunta con \(B\) mediante una densidad integrable. La ponderación se hace tras la identidad exacta (48.1), sin pedir integrabilidad uniforme en \(W\). La constante restada a cada fila solo modifica el término inicial de la fila \(i\) y se cancela al reanclar.

Intenté producir una lista que ganara longitud positiva pasando por varias rampas. Si la primera porción positiva está en la fila \(j\), todas las posteriores están a la derecha de su inicio y terminan a más tardar en \(x_j\), pues los índices solo disminuyen. Toda la longitud positiva cabe en una banda de anchura uno. Si \(\ell_i\) es la longitud positiva en la fila inicial, la ganancia total positiva está acotada por

\[
 iW\ell_i+(i-1)W(1-\ell_i)
 \le iW-W\min\{(x_i-p_i)_+,1\}.
\]

En el tramo recorrido de \([x_i,x_i+1]\) todas las filas disponibles tienen derivada \(-2W\) casi en todas partes. Esta pérdida se suma a la anterior. La desigualdad (48.9) vale también con picos coincidentes o si no se recorre ninguna porción positiva.

Como \(r_p=\max_j|p_j-x_i|\), la penalización elimina simultáneamente toda lista con algún punto a distancia al menos \(\varepsilon\). En efecto, para cada uno de los dos supremos sin perturbación, sea \(D\) su ventaja finita sobre la lista constante. Basta \(W\min\{\varepsilon,1\}>D\). Dentro de la ventana, la continuidad de la oferta sin perturbar y el signo no positivo de la corrección acotan el supremo por arriba, mientras la lista constante lo acota por abajo. Esto prueba (48.10) simultáneamente para cualquier lista finita fijada. La resta de \(U_i^W(x_i)\) es legítima porque pertenece a los datos transformados conservados. La convergencia casi segura en cada realización y la igualdad en ley para cada \(W\) entero dan las distribuciones finito-dimensionales de la hoja. La composición anterior concluye la identificación del campo.

## 6. Verificación externa y sugerencias editoriales

Como comprobación independiente, el enunciado continuo también cae bajo [Dauvergne y Zhang, v3, teorema 1.3 y ecuación (7)](https://arxiv.org/pdf/2412.13032v3#page=5). Se toma \(K_{s,t}f=A_{s,t}f\) en las listas racionales y \(K_{s,s}\) identidad. La cota parabólica da salidas en el espacio de [su ecuación (2)](https://arxiv.org/pdf/2412.13032v3#page=2). Las leyes del tercer supuesto dan las marginales de [su ecuación (6)](https://arxiv.org/pdf/2412.13032v3#page=4). Las hojas de intervalos disjuntos son independientes al completar una partición, y la acción conmuta con sumas de constantes. Si \(g\le K_{s,r}f\), aplicar la desigualdad triangular a cada par de picos da \(K_{r,t}g\le K_{s,t}f\). Los picos individuales recuperan el campo racional y la continuidad termina. Aplicar directamente su teorema 1.1 exigiría justificar además las marginales de varios tiempos desde un solo origen.

Recomiendo mencionar expresamente el teorema 1.3 de esa versión al situar la contribución de §§47–48, distinguiendo el enunciado ya cubierto y la demostración propia para núcleos continuos. Otra mejora opcional sería añadir la referencia directa al lema 9.1 de DOV junto a (47.6). Ninguna de estas precisiones requiere cambiar una hipótesis o un exponente.
