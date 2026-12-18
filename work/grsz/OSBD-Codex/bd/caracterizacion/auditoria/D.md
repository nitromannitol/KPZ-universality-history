# Revisión independiente D · Cancelación y configuraciones excepcionales

15 de diciembre de 2026, Santiago. Alcance matemático de §§47–48, desde la estimación por celda hasta la igualdad conjunta que conserva los brownianos iniciales. Incluye la variante de parámetros comunicada para la prueba autónoma. Quedan fuera la perturbación posterior de la lista y las aplicaciones.

**Dictamen.** No encontré una implicación injustificada en este tramo. Verifiqué la suma para ambas elecciones de parámetros. En la variante da \(O_\gamma(\varepsilon^{25/64})\) hasta \(1-\gamma\), más \(O(\gamma^{1/3})\) en el último intervalo. Para cancelar por Taylor basta la igualdad de las medias de cada coordenada dado el exterior, antes de restringir por el éxito de la localización. Hay una ambigüedad en la notación de la fuente de (104), resuelta abajo para los tiempos que se usan.

## 1. Qué queda fijo en la comparación

En §48, líneas 28–51, tomo \(A,R,B\) mutuamente independientes, \(0\le s<t\le1-\gamma\) deterministas y
\[
 \mathcal F=\sigma(B,R_{0,s},A_{t,1}),\qquad
 H_i=R_{0,s}U_i,\quad G_i=A(\cdot,t;y_i,1).
\]
Con \(s=0\) se usa la identidad. Por independencia en intervalos sucesivos y por la construcción producto, cada \(P\in\{A_{s,t},R_{s,t}\}\) es independiente de \(\mathcal F\). Para cada \(i\) la igualdad de ley de la salida continua desde el único perfil \(H_i\) implica la igualdad condicional de ley de
\[
 V_i(P)=\sup_z\{(P H_i)(z)+G_i(z)\}.
\]
Basta aplicar la identidad para entradas deterministas y luego integrar respecto del exterior. Los supremos se escriben sobre racionales por continuidad y el crecimiento parabólico los hace finitos. Así se evita elegir conjuntos nulos simultáneos para todos los perfiles. También queda fijado \(m_i=\max(H_i+G_i)\). Nada en este paso identifica la ley conjunta de las \(V_i\).

Denoto por \(J\) la incompatibilidad de §48, líneas 124–139. Es \(\mathcal F\)-medible. Con \(E_i=\{H_i+G_i\ge m_i-\alpha\}\) compacto, la distancia de \(I\) a \(E_i\) es a lo sumo \(q\) si y sólo si el máximo de \(H_i+G_i\) en \(I+[-q,q]\) alcanza el umbral. La variación de \(H_k-H_i\) se comprueba por su oscilación en la celda cerrada. Las constantes de anclaje desaparecen en ambos criterios. La ley de la pareja reanclada se usa **sin condicionar en \(B\)** al acotar \(\mathbb P(J)\). Para una lista fija de destinos, incluso repetidos, se puede sumar sobre \(i<k\) sin independencia entre columnas. Para \(k=1\), \(J\) es vacío.

## 2. Auditoría de la cota por celda

Tomo \(d=t-s=\varepsilon^3,\ r=\varepsilon^{-1/64},\ L=r^3,\ q=\varepsilon^2 r^2,\ \alpha=\varepsilon r^3,\ \Lambda=r^5\). Cada error rápido se puede acotar por \(C_{N,\gamma}\varepsilon^N\) para cualquier \(N\) fijo. Las constantes admiten dependencia de la lista fija y de los tests. La uniformidad se refiere a cada par determinista \(s,t\) del rango, con \(\gamma>0\) fijo.

**Ramas inferiores.** Según [DOV, Lema 9.1](https://arxiv.org/pdf/1812.00309v7#page=46), la desigualdad de cuadrángulo vale para la hoja de referencia. Se puede reflejar la columna y usar la referencia por su ley marginal de proceso. En la comparación con los dos perfiles de derivas \(\pm\Lambda\), para \(w=1-t\ge\gamma\) el óptimo determinista es \(b_*=v\pm w\Lambda/2\). En la ventana de radio uno y con destino fijo, \(L/\Lambda=r^{-2}\). Por ello los orígenes del lado incorrecto tienen distancia \(D\ge\gamma\Lambda/4\) de \(b_*\) para \(r\) grande. Con el control de crecimiento limitado por \(r\), el cociente entre el error en los dos puntos y la pérdida \(D^2/w\) es \(O_\gamma(r\Lambda^{-5/4})=O_\gamma(r^{-21/4})\), uniformemente en el origen. El resto tiene probabilidad rápida por momentos de todo orden.

En la coordenada reflejada, hacia la derecha se toma el optimizador de la deriva menor en el extremo derecho como competidor en el centro. Hacia la izquierda se toma el de la deriva mayor en el extremo izquierdo. Así se obtienen las dos cotas inferiores, ambas de deriva \(-\Lambda\) en distancia. Por [BSS, Teorema 2.1, ecuación (3.3)](https://arxiv.org/pdf/2203.13242v8#page=11) y [fórmula (D.1) y Definición D.1](https://arxiv.org/pdf/2203.13242v8#page=63), los incrementos de la deriva mayor a la izquierda dependen sólo de incrementos hasta el centro, al restar el nivel del centro en ambos supremos. Los de la menor a la derecha usan sólo incrementos posteriores. Son independientes bajo la ley sin recortar. Se construyen aparte de los brownianos \(C_1,C_2\) que representan la pareja \(H_i,H_k\). Todo esto se hace para una celda determinista y una pareja a la vez.

**Oscilación.** Uso [DOV, Lema 10.4 y (104)](https://arxiv.org/pdf/1812.00309v7#page=56) para dos evaluaciones con **los mismos dos tiempos**. En la notación de la Proposición 10.5, la igualdad de las duraciones por sí sola no basta para (104). Por ejemplo, con intervalos disjuntos de igual duración y argumentos espaciales arbitrariamente próximos, las alturas corregidas son independientes y no degeneradas. La cota gaussiana en unidades de la raíz de la distancia espacial sería imposible. Aquí se fija \(\tau=0\) en el lema a tiempos \(0,1\) y se aplica la escala de la referencia para \(w\), que conserva la constante de la cota en esas unidades.

Para \(\widehat G(x)=G_i(x)+(x-y_i)^2/w\) resulta
\[
 \|\widehat G(x)-\widehat G(x')\|_p\le C_p |x-x'|^{1/2}.
\]
En \([z-2q,z+q]\), el máximo de incrementos adyacentes de la malla diádica de nivel \(j\) tiene norma a lo sumo \(C_p\sqrt q\,2^{j(1/p-1/2)}\). Al sumar con \(p>2\) y usar continuidad se controla la oscilación. Al deshacer la corrección parabólica se añade \(O_\gamma(Lq)=O_\gamma(\alpha r^{-62})\) y \(\alpha/\sqrt q=r^2\). Markov con \(p\) arbitrariamente grande da error rápido. Lo mismo vale para \(C_1,C_2\) por maximalidad browniana y \(q=o(\alpha)\). Esta derivación prescinde de ramas superiores para la columna.

**No colisión.** En la celda \([z-q,z]\), un incremento del máximo corrido de \(C_2-C_1\) obliga a que el máximo hasta \(z\) se alcance allí. Si además \(E_i\) intersecta la ventana y las tres oscilaciones están acotadas por \(\alpha\), al restar los valores en \(z\) quedan
\[
 \Delta C_1+\Delta G_i\le3\alpha\quad\text{en toda la recta},\qquad
 \Delta C_2-\Delta C_1\le2\alpha\quad\text{a la izquierda}.
\]
Restringir a distancia \(\Lambda^{-2}\) y sustituir \(\Delta G_i\) por cada cota inferior sólo debilita estas condiciones. Se elimina la restricción de éxito tras sumar la probabilidad de los fallos por separado. Las ramas se usan bajo su ley original. Al multiplicar alturas por \(\Lambda\) y reescalar la longitud a uno, las derivas tienen módulo a lo sumo uno y \(h=4\alpha\Lambda\) deja holgura estricta. A la derecha se exige \(C_1^+<-D^++h\), a la izquierda \(C_2^--h<C_1^-<-D^-+h\), en notación reescalada.

Para \(n=2,3\), la reflexión tras la primera colisión da, sin derivas, el determinante gaussiano de §47, líneas 330–349. Con separaciones \(h\), extraer las gaussianas deja el Vandermonde en \(e^{h b_j/2}\). Cada diferencia aporta un factor \(h\) por el teorema del valor medio, con resto acotado por un polinomio por \(e^{C\sum |b_j|}\) para \(h\le1\). Con derivas acotadas cambian las densidades de los extremos por un factor de este mismo tipo y se conservan las leyes de los puentes. La gaussiana sigue siendo integrable con ese peso. Las probabilidades son \(O(h)\) y \(O(h^3)\). La independencia de los dos lados da \(O(h^4)\) por celda. No se necesita independencia entre celdas.

## 3. Localización y lectura común

En §48, líneas 55–114, las envolventes usadas siguen bastando con \(L=r^3\). Para \(M=|x|+|z|\ge L\), la razón entre \(r(1+M)^{3/4}\) y \(M^2\) es \(O(r^{-11/4})\). La pérdida cuadrática absorbe también el término lineal y el coste de probar en cero. Para el máximo separado a \(|z|\le L\) se prueba en \(x=z\) y se usa \(|x-z|\ge |x|/2\) cuando \(|x|>2L\). La cola del control global por encima de \(r\) es rápida. En el compacto de radio \(3L\) hay \(O((L/\varepsilon^2)^2)=O(r^{262})\) cuadrados para el núcleo y \(O(r^{131})\) intervalos dobles para cada perfil. La cota por unidad en momentos arbitrarios y el máximo browniano permiten pagar todas las pruebas con umbral \(\varepsilon r\) y error total rápido.

Con \(|x-z|=b\varepsilon^2\), el exceso de la oferta sobre \(H_i(z)\) está acotado por \(\varepsilon[(2+b)r-b^2]\). Para \(b\ge r^2\) esto es menor que \(-\varepsilon r\), que se alcanza o mejora probando en \(z\). El supremo de la cota es \(\varepsilon(2r+r^2/4)<\alpha/3\) para \(r\) grande. En consecuencia, en el evento de éxito \(T_P\), con \(\mathbb P(T_P^c)\) rápida, se localizan los orígenes a distancia \(q\), vale \(\|V(P)-m\|_\infty\le\alpha\) y se pueden tomar los máximos finales en \(E_i\).

Sobre \(J^c\cap T_P\), cada segmento de \(z\in E_i\subset[-L,L]\) a \(x\) con \(|x-z|\le q\) sólo encuentra celdas probadas. Sus constantes de \(H_k-H_i\) coinciden en los extremos comunes. Los orígenes óptimos de ambos perfiles caen en esa vecindad. Así \((P H_i)-H_i=(P H_k)-H_k\) en \(E_i\). La cota \(\alpha/3\) para ambos incrementos en todo \([-L,L]\) impide que la lectura común maximice fuera de \(E_i\). Por tanto \(V=\widetilde V\) allí, con \(\widetilde V\) de §48, líneas 141–145. Dado el exterior se compara la ley **entera** de \(\widetilde V\), función de la única salida \(P H_k\). Reemplazarla por \(V\) cuesta a lo sumo \(2\mathbb P(T_P^c)\) para un test acotado por uno multiplicado por \(\mathbf 1_{J^c}\psi(B)\), con \(|\psi|\le1\).

## 4. Cancelación sobre \(J\)

Por Taylor en \(m\), con \(|\partial_{ij}\varphi|\le1\), el resto satisface
\[
 |\mathcal R_P|\le (k^2/2)\|V(P)-m\|_\infty^2 .
\]
Los coeficientes de orden cero y uno, incluido \(\mathbf 1_J\psi(B)\), quedan fijados por \(\mathcal F\). La igualdad condicional de las medias de cada \(V_i\) elimina esos términos **antes** de imponer \(T_P\). En particular basta estimar
\[
 \mathbb E[\mathbf 1_J|\mathcal R_P|]
 \le \tfrac{k^2}2\big\{\alpha^2\mathbb P(J)
       +\|\|V(P)-m\|_\infty\|_4^2\,\mathbb P(T_P^c)^{1/2}\big\}.
\]
Las cuartas potencias están controladas uniformemente en el rango indicado. Puede restarse \(H_i(0)\) tanto de \(V_i\) como de \(m_i\). Probar en cero da una cota inferior y absorber los términos subcuadráticos de las envolventes por el coste cuadrático da una cota superior polinómica en el control. El nivel \(H_i(0)\) también es integrable por la misma comparación con el perfil inicial anclado y la hoja de duración \(s\le1\). Esto justifica §48, líneas 176–199.

Un ejemplo muestra por qué importa el orden. Si \(Z,Z'\) son signos simétricos independientes y \(\mathcal F\) es trivial, los vectores \(\alpha(Z,Z)\) y \(\alpha(Z',-Z')\) tienen las mismas marginales. Al recortar por \(\{Z=1\}\) la primera media deja de coincidir. Aun sin recorte, el test \(\sin v_1\sin v_2\) distingue las leyes en \(2\sin^2\alpha\). En general la coincidencia marginal permite un resto cuadrático y no permite descartar los términos mixtos.

**Variante autónoma con resto globalmente acotado.** Para el test \(\psi(B)e^{i\theta\cdot V(P)}\) poner
\[
 b_j(P)=e^{i\theta_j(V_j(P)-m_j)}-1,\qquad
 Q_P=\prod_j(1+b_j(P))-1-\sum_j b_j(P).
\]
Los sumandos individuales se cancelan exactamente entre las dos elecciones de hoja al condicionar en \(\mathcal F\), incluso con el factor \(\mathbf 1_J\psi(B)e^{i\theta\cdot m}\). Sobre \(T_P\) cada \(|b_j|\le|\theta_j|\alpha\), y todo monomio de \(Q_P\) contiene al menos dos factores distintos. Así \(|Q_P|\le C_{k,\theta}\alpha^2\). Siempre \(|Q_P|\le2+2k\) porque el producto tiene módulo uno. Esta variante evita la cuarta potencia y Cauchy–Schwarz. Los tests determinan la ley conjunta al tomar \(\psi\) indicador de cualquier evento de \(B\) y usar unicidad de la transformada de Fourier de las medidas finitas resultantes.

## 5. Balance y último intervalo

| Cantidad | Orden en la variante | Potencia de \(r\) |
|---|---|---|
| Separación \(h\) | \(\varepsilon r^8\) | \(-56\) |
| Cota por celda \(h^4\) | \(\varepsilon^4r^{32}\) | \(-224\) |
| Número de celdas \(O(1+L/q)\) | \(\varepsilon^{-2}r\) | \(129\) |
| \(\mathbb P(J)\), cota | \(\varepsilon^2r^{33}\) | \(-95\) |
| \(\alpha^2\) | \(\varepsilon^2r^6\) | \(-122\) |
| Error por paso | \(\varepsilon^4r^{39}\) | \(-217\) |
| Pasos hasta \(1-\gamma\) | \(\varepsilon^{-3}\) | \(192\) |
| Error sumado | \(\varepsilon^{25/64}\) | \(-25\) |

Con una sola potencia de \(\alpha\), la cota sumada crecería como \(r^{36}\). En los parámetros originales, \(\Lambda q/\alpha=\sqrt\lambda\,u^{11}\), \(\alpha/\sqrt q=u^{5/2}\), la longitud \(u^{-28}\) deja derivas de módulo a lo sumo \(u^{-2}\), y el producto \(O(\lambda^2u^{72})O(\lambda^{-1}u^7)\) vale \(O(\lambda^{0.921})\). Al debilitarlo a \(\lambda^{0.9}\) se obtiene \(0.9+0.992=1.892\) frente a \(0.9+0.496=1.396\) con una sola potencia. Redondear a \(1.89\) y sumar \(O(\lambda^{-3/2})\) pasos deja \(O(\lambda^{0.39})\).

Para cada \(\gamma\) fijo se elige \(d=(1-\gamma)/n\) y se suman las diferencias consecutivas de esperanzas. Los eventos de éxito de distintas etapas pueden depender entre sí. En el intervalo final, con \(H_i=R_{0,1-\gamma}U_i\), los incrementos de \(H_i\) centrados en \(y_i\) a escala espacial \(\gamma^{2/3}\) y divididos por \(\gamma^{1/3}\) tienen ley browniana de varianza dos y deriva \(a_i\gamma^{1/3}\), independiente de cada hoja final. En las mismas unidades la parábola es \(-x^2\). Probar en cero y absorber el crecimiento browniano y el de la hoja corregida por la parábola acota en \(L^1\) el exceso absoluto con constante uniforme. En unidades originales da \(O(\gamma^{1/3})\) para cada coordenada y para el test fijo por Lipschitz. Se toma primero \(n\to\infty\) y después \(\gamma\downarrow0\). Esto prueba la identificación conjunta con \(B\) del tramo auditado.
