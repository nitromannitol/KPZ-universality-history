# Comparación de masas de barreras con fase y dirección variables

**15 de diciembre de 2026. Objetivo B.** Se obtiene un error de potencia en una comparación integrada de dos restricciones, una sobre la entrada y otra sobre la salida. Las cantidades de puntos de ambas listas pueden crecer sin restricción. La unidad asintótica es el número macroscópico de avances. Se usan los controles de entrada y de los tramos de [381].

## 1. Resultado

Usamos [381, §5] con $K$ grande, $0<c\le c_0<1$ y fase $\theta\in[0,1)$. Escribimos $A=A_{0,1}$ para el campo crudo y $R=R_{0,1}$ para la lámina del paisaje. Sean $f,-g$ perfiles de espigas, reales en respectivas listas finitas no vacías e inactivos con valor $-\infty$ fuera. Para un núcleo $P$, con $\mu$ la ley de $z+\beta$ integrada en $dz$, $\beta$ browniano bilateral de varianza dos independiente del núcleo, ponemos
$$
 \begin{aligned}
    \mathcal K(P;f,g)
         &=\int\mu(dh)\mathbf1_{\{h\ge f\}}\Pr(Ph\le g)\\
         &=\mathbb E\left[\inf_y\{g(y)-P\beta(y)\}
                              -\sup_x\{f(x)-\beta(x)\}\right]_+ .
 \end{aligned}
$$
Para $P=A$ el operador usa los supremos dentro de las celdas de origen. El nivel se integra después de fijar los incrementos y el núcleo, lo que da la segunda expresión.

**Teorema.** Existen $\zeta>0$, $K_0,C$ según $c_0$ tales que para $K\ge K_0$
$$
   \boxed{\displaystyle
    |\mathcal K(A;f,g)-\mathcal K(R;f,g)|\le C K^{-\zeta}}             \tag{1}
$$
si en ambas listas las posiciones y niveles activos son de módulo $\le K^\zeta$. La cota es uniforme en las listas deterministas, la fase y la dirección. No se da una comparación para posiciones elegidas según los campos.

La fuente de comparación es la serie de tiempo finito de `../avances/auditoria_kpz/`, leída el 15 de diciembre. En `alternativas/` usamos N286, `hueco_browniano.md` 56e2e46c6a93ba2f §§1–3, N292, `finito_visitas.md` 51eec92702830f94 §§1–4 y N293, `finito_barreras.md` 2b3b6fbb61577c13 §§1–4. Están verificadas las implicaciones LH1 y LF3–6 en `DEPENDENCIAS.md` 47f5b15660b734a1. Para los dos últimos se consultó también N294 de [381], especialmente la advertencia de §7 sobre independencia de las instrucciones. Los pasos de comparación que siguen mantienen los tamaños y los errores de esas pruebas. Reemplazamos todas las aplicaciones al modelo físico por [381] y precisaremos el costo al retirar los recortes. La comparación no presupone un error cuantitativo del campo.

## 2. Qué se compara en una visita

Recordamos el argumento de N292 y verificamos su alcance. En las unidades de **un** intervalo de duración reducida $S$ escribimos $Y=P\beta$, $X=Y-\beta$, con $P$ como en [381, (2)] o la referencia normalizada. Para $l$ auxiliar usamos $\simeq$ de [381, §4], con error rápido. En la referencia rigen las igualdades de equilibrio y la localización de [289, (3)–(4)] por [290, §3]. En ella se tiene además la localización del origen para entradas $\beta+g$ con $g$ de constante de Lipschitz $\le2$, por el descuento cuadrático de [289, (2)] sumado en cajas y la cota browniana de [381, §2].

Usamos indeterminadas $p_1,p_2,z$ en series **formales** coeficiente a coeficiente. Si $L$ está entre dos potencias positivas fijas de $l$, sea
$$
 \begin{aligned}
 T_L(p_1,p_2)&=\exp\{p_1(\beta(0)-\beta(-L))
                    +p_2(\beta(L)-\beta(0))-L(p_1^2+p_2^2)\},\\
 H_L(p_1,p_2;z)&=\mathbb E[T_L(p_1,p_2)e^{z X(0)}],
       \qquad J_L(p_1,p_2)=H_L(p_1,p_2;p_1-p_2).
 \end{aligned}
$$
Trasladar el centro cuesta error rápido por [381, §4]. Cambiar $L$ a $L/8$ cuesta también error rápido al restringir el origen al menor radio, truncar la corriente y luego integrar los incrementos gaussianos independientes exteriores. La restricción con el núcleo completo es legítima por [381, §2].

En la diagonal, $\partial_z H_L(u,u;0)\simeq u^2$. En efecto para $u$ real, $|u|\le1$, ponderar por $T_L(u,u)$ cambia la deriva en $[-L,L]$ a $2u$. Se puede proseguir esa deriva a la recta a costo rápido por (3) de [381] aplicado a los dos perfiles y por el argumento indicado para la referencia. Se obtiene la aproximación en valores por [381, (4)] y en la referencia por (Est). A cada orden fijo $j$, las derivadas de la esperanza ponderada están acotadas por potencias de $L$ porque bajo la nueva ley $\beta(L)-\beta(-L)-4Lu$ es gaussiana de varianza $4L$ y la corriente conserva momentos uniformes. Se justifica la derivación a $L$ fijo por Hölder y momentos exponenciales gaussianos. Por diferencias progresivas en cero de paso $l^{-b}$, el error de derivación es a lo sumo $C_j l^{-b}\sup_{|u|\le1}|m_L^{(j+1)}(u)|$ con $m_L(u)=\mathbb E[T_L(u,u)X(0)]$. Se elige $b$ grande y después se exige el orden correspondiente en el error de valores para absorber $l^{jb}$. Esto prueba la identidad de cada coeficiente.

Al inclinar ahora los incrementos de $Y$ en uno o dos intervalos consecutivos de longitud $8L$, el resultado normalizado tiene esperanza $\simeq1$ por [381, §4]. En los extremos se localizan las corrientes con radio $L$. Se separan los grupos de auxiliares junto con sus incrementos de entrada y se integran los tramos intermedios de la inclinación normalizada a uno. Queda el producto de los $J_L$ de parámetros consecutivos, empezando y terminando en el parámetro cero. El costo es rápido por los momentos a grado fijo. Resulta $J_L(p_1,p_2)\simeq D_L(p_1)/D_L(p_2)$ con $D_L(p)=J_L(p,0)$. Derivar en la primera variable en la diagonal usa $H_L(p_1,p_2;0)=1$ y da $D'_L(u)/D_L(u)\simeq u^2$. Por tanto
$$
                     J_L(p_1,p_2)\simeq e^{(p_1^3-p_2^3)/3}.
$$

Sea $\mathcal Y$ una lista creciente polinómica en una ventana de largo polinómico, con primero $a$, último $b$ y $W=(Y(y)-Y(a))_{y\in\mathcal Y}$. Admitimos $a=b$. Con $W_0$ el análogo de entrada y $\phi$ test de cota y constante Lipschitz polinómicas, N292 §2 da
$$
 \mathbb E[e^{u(Y(a)-\beta(a-L))+w(\beta(b+L)-Y(b))}\phi(W)]
       \simeq e^{L(u^2+w^2)+(u^3-w^3)/3}\mathbb E\phi(W_0).
                                                                    \tag{2}
$$
En efecto se inclina la salida en los huecos de longitud $L$ adyacentes a $[a,b]$. Por [381, §4] la media con esa inclinación normalizada es $\simeq\mathbb E\phi(W_0)$, por independencia browniana. Al expresarla en la entrada, los extremos exteriores llevan factores $e^{-u X(a-L)},e^{w X(b+L)}$. Al localizar con radio $L/8$ **toda** la lista, se separan esos dos grupos del central y se completan los incrementos normalizados de cada grupo por copias independientes. El factor exterior es $J_L(0,u)J_L(w,0)$ y el central es el lado izquierdo de (2) multiplicado por $e^{-L(u^2+w^2)}$, a error rápido. Esto verifica el signo.

Para $Q=L^2$ sustituimos $Y$ en la lista central por la versión localizada $\widehat Y$ de radio $L/8$ y alargamos los dos huecos a $Q$. Se leen en orden la diferencia desde $\beta(a-Q)$ hasta $\widehat Y(a)$, los incrementos consecutivos de $\widehat Y$ en la lista y la diferencia desde $\widehat Y(b)$ hasta $\beta(b+Q)$. Añadimos ruidos uniformes independientes de radio $\varepsilon$ de inversa polinómica sólo a los incrementos de la lista. A error rápido en variación total el vector tiene la ley producto
$$
          \rho_Q\otimes\mathcal L(\text{incrementos de }\beta
                        \text{ con sus ruidos})\otimes\check\rho_Q . \tag{3}
$$
Aquí $\rho_Q$ es la convolución de la ley de $Y(0)-\beta(-L)$ en la referencia con una normal de varianza $2(Q-L)$, y la marca superior denota cambio de signo. En (2) las series de los dos extremos se obtienen como momentos de copias independientes de ese primer dato de referencia antes de convolucionar, negando la segunda. Esto usa la lista unitaria en (2).

En efecto, en la lista localizada los dos incrementos exteriores añadidos son normales de esa misma varianza, independientes entre sí y de los datos interiores. Para la densidad conjunta de esas normales trasladada por el vector de dos extremos cortos, el resto en norma uno al desarrollar hasta grado $j-1$ cuesta en media $C_j Q^{-j/2}L^{j/2}=C_j Q^{-j/4}$ por las cotas de momentos de [381, §2]. Frente a cualquier test boreliano acotado por uno, cada coeficiente de grado $i<j$ tiene después de integrar un test de la lista central con norma $\le C_i Q^{-i/2}$ y constante Lipschitz $\le C_i Q^{-i/2}|\mathcal Y|/\varepsilon$, por traslación de las densidades uniformes de los ruidos. Así se puede usar (2) a ese grado. Elegir primero $j$ y luego la precisión para sus coeficientes justifica (3), también por proyección si falta alguno de los extremos. Esta es la regularización de N292 §3. No se compara directamente en variación total la lista de red con la browniana.

## 3. Dos orientaciones de una losa

Para $m$ grande entero escribimos
$$
 \begin{gathered}
  d=1/m,\quad \lambda=d^{2/3},\quad l=1/\lambda,\quad S=Kd,\\
  q=\lambda^{0.99},\quad Q=L_0=\lambda^{-0.01},\quad
   x_0=-q\lceil L_0/q\rceil,\qquad U=L_0^2,\qquad
     \delta=\lambda^{0.04},\qquad a_*=q^{0.49}.
 \end{gathered}
$$
En [381, §5] la losa $A_{s,s+d}$ al pasar al horizonte $S$ cambia la fase pero conserva los parámetros de (1) de aquella nota. Por tanto las alturas y posiciones de §2 se multiplican por $\sqrt\lambda$ y $\lambda$ para volver a las unidades de $K$. Entre celdas de ancho $q$ el hueco normalizado es precisamente $Q$. La comparación se realiza en los pares $(h,h')$ de orientaciones
$$
          (z+\beta_d,z+A_{s,s+d}\beta_d),\qquad
          (-z-R_{-s-d,-s}\beta_d,-z-\beta_d)
$$
integrados en $dz$, con $\beta_d$ browniano de varianza dos en las unidades totales, independiente de la losa respectiva. En cada orientación se exige $|h(x_0)|\le U$. Se puede integrar primero el nivel $w=h(x_0)$ con $dw$ en $[-U,U]$, pues el cambio es una traslación con posible reflexión. Así la masa se calcula como $2U$ veces una probabilidad con $w$ uniforme independiente. Los incrementos de $h$ son exactamente brownianos en las dos orientaciones, por [289, (3)] en la inversa.

Dividimos $[x_0,-x_0]$ en celdas de ancho $q$ y cada una en $\lceil q/\lambda^{10}\rceil$ subintervalos iguales. Se empieza en $h$ con el nivel $w$. En cada celda se puede leer el perfil actual en la malla fina o cambiar de perfil saltando la celda. Para la primera elección se entregan los incrementos verdaderos consecutivos más ruidos independientes de radio $\sqrt\lambda\,\lambda^{30}$. Para la segunda se entrega el valor verdadero del perfil nuevo en el borde derecho menos el valor verdadero del anterior en el borde izquierdo. Siempre se suman los incrementos al nivel presentado. Cualquier valor así reconstruido difiere del verdadero en a lo sumo $C\lambda^{-10.01}\sqrt\lambda\,\lambda^{30}\le\lambda^{10}$.

Las leyes de las lecturas adaptadas en ambas orientaciones tienen variación total rápida por N292 §4. Explicitamos las condiciones. Las instrucciones son borelianas y comunes. El procedimiento sólo usa lecturas entregadas y parámetros externos independientes **conjuntamente** de la pareja y los ruidos. La decisión de volver se toma antes de la lectura de retorno. Se localiza en un solo acoplamiento la lista completa de puntos de malla con radio normalizado $\sqrt Q/8$, incluyendo el punto de anclaje en la orientación inversa. El nivel $w$ se conserva. Para cada itinerario fijo las visitas al perfil que usa la salida de la losa incluyen la diferencia de entrada a ese perfil y la de salida si existen. Los intervalos de incrementos de entrada de los grupos sucesivos tienen interiores disjuntos y los centros auxiliares de visitas diferentes se separan al menos $2q$ en coordenadas totales. En particular $2\lambda\sqrt Q/8<q$. Hay independencia de grupos. Una visita se compara por (3), negando en la orientación inversa. El intermediario común usa incrementos brownianos con ruido, y diferencias de cambio independientes de leyes $\rho_Q$ de $h$ a $h'$ y $\check\rho_Q$ en el retorno, multiplicadas por $\sqrt\lambda$. Las visitas inicial y final pueden carecer de uno o de ambos extremos. A prefijo fijo se restringe cada ley a las decisiones que llevan a su final sin normalizar. Se suma el error sobre los finales posibles y se itera usando la contracción por núcleos de probabilidad. Los errores se multiplican así por un polinomio en el número de celdas. La lista común permite sumar las submedidas como una probabilidad. No se paga el número de itinerarios.

## 4. Barreras en una losa

Sean $F_0,-G_0$ dos formas independientes conjuntamente de la losa, la entrada y los ruidos. Las recortamos al intervalo $[-L_0/2,L_0/2]$. Admitimos funciones continuas en ese intervalo, escalonadas en una partición finita en celdas semiabiertas con posibles valores propios en puntos frontera, o listas finitas de espigas. Se permite inactividad con valor $-\infty$ en celdas o fuera de las listas. Sean $b$ uniforme en la red $h_K\mathbb Z\cap[-\delta,\delta]$, $h_K=(\omega K^{2/3})^{-1}$, y $v$ uniforme en $[-\delta,\delta]$, independientes entre sí y de todo lo demás. Se tiene $h_K\le q$ para $S\ge l^{a}$ con $a$ grande fijo. Ponemos $F=F_0$, $G=G_0(\cdot-b)+v$. Denotamos por $\mathcal K^\pm_U$ las dos masas de §3 restringidas por $h\ge F$, $h'\le G$. Con promedio $\mathbb E_*$ en $b,v$ se cumple, a formas fijas,
$$
      \mathbb E_* |\mathcal K^+_U-\mathcal K^-_U|
                                     \le C\lambda^{1.8}.           \tag{4}
$$

Detallamos el uso de N293 §2. Por [381, §§2 y 4], salvo fallo rápido la oscilación del conjunto de valores de ambos perfiles en cada par de celdas consecutivas es $\le a_*/2$, y la de cada perfil en cada subintervalo fino es $\le\lambda^3$. Para lo primero basta pedir oscilaciones individuales $\le a_*/8$ y diferencia en el extremo izquierdo $\le a_*/4$. Las razones de los umbrales por las unidades correspondientes son de orden $\lambda^{-0.0099}$, $\lambda^{-0.0149}$ y, para el paso fino, $\lambda^{-2}$. Hay a lo sumo un polinomio de pruebas en $l$. Se cubren también los dos lados de las celdas del modelo.

En un borde con valor presentado $z_j$, llamamos segura a la primera restricción en una celda si $z_j>\sup F+2a_*$ allí, y segura a la segunda si $z_j<\inf G-2a_*$. En el borde inicial la del perfil opuesto en la primera celda es vacía.

* Si la restricción opuesta es segura en la celda siguiente leemos la presente en el perfil actual, verificando cada subintervalo cerrado por su valor presentado izquierdo contra el supremo o ínfimo de la restricción presente. Se rechaza si falla.
* En otro caso se pide seguridad del perfil actual en la celda presente y la siguiente. Se rechaza si falta y si se cumple se cambia de perfil saltando la celda presente.

Se considera vacía la celda después de la última. En el acierto de oscilación cada seguridad se conserva al pasar al perfil verdadero. La primera opción deja certificada la restricción opuesta para la celda siguiente y la segunda certifica la que se abandona en ambas celdas. Terminar sin rechazo implica ambas restricciones con relajación $2\lambda^3$. Si las restricciones valen con margen $2\lambda^3$ no hay rechazo por la prueba fina. La diferencia de masas entre los dos márgenes es $O(\lambda^3)$, pues a incrementos fijos sólo se mueven los dos extremos globales del intervalo de niveles admisibles. No se condiciona en un itinerario que podría depender del nivel.

Para el rechazo por falta de seguridad recordamos el conteo. Para una forma $U_0=F_0$ o $-G_0$ y $x$ real, sea $S_x=\sup_{[x,x+2q]} U_0$. Denotamos por $p_{U_0}(x)$ la probabilidad de $S_x>-\infty$ y de que un browniano de varianza dos satisfaga
$$
                B(y)-B(x)\ge U_0(y)-S_x-5a_*
                         \quad\text{para todo }y .
$$
Con $x_j=x_0+jq$ los bordes izquierdos se tiene
$$
      \sum_j p_{U_0}(x_j)\le C(1+a_*^2/q),\qquad
       \sup_x\mathbb E_b p_{U_0}(x-b)\le C a_*^2/\delta.            \tag{5}
$$
En efecto salvo una probabilidad $\le C\exp(-c_1a_*^2/q)$ por cada $x$, la oscilación desde $x$ en ese par es a lo sumo $a_*$. Un punto de la forma a distancia vertical $\le a_*$ de $S_x$ queda entonces a distancia vertical $\le7a_*$ del máximo de la envolvente semicontinua superior de $U_0$ menos $B$. El supremo global frente al camino continuo no cambia al tomar esa envolvente. Por N286, (Empaquetamiento), el conjunto de estos casi maximizadores se cubre por intervalos de radio $a_*^2$ en número de esperanza acotada por una constante absoluta. Esta aplicación usa varianza dos, una forma determinista y soporte compacto. Si falta toda actividad no hay que contar. Cada intervalo del cubrimiento alcanza $O(1+a_*^2/q)$ posiciones de la malla de celdas y $O(1+a_*^2/h_K)$ de la red trasladada. Para la segunda se divide por al menos $\delta/h_K$ posiciones, con $h_K\le q\le a_*^2$. La excepción de oscilación se promedia en la segunda red, sin multiplicarla por su cardinalidad.

Si ocurre el rechazo por falta de seguridad bajo las restricciones verdaderas, con $x=x_j$, $S_x$ para $F_0$, $I_x=\inf_{[x,x+2q]}G_0(\cdot-b)$ y $B_1=h-w$, la prueba y las oscilaciones implican
$$
          S_x-a_*\le w+B_1(x)\le S_x+3a_*,\qquad
    w+B_1(x)-I_x-a_*\le v\le w+B_1(x)-I_x+3a_* .
$$
En todo el soporte $h\ge F$ y $h\le G+a_*$. Se obtienen las dos condiciones de (5) a la vez, con los incrementos de $h$ y de $-h$, sin depender de $w,v$. Tienen probabilidad conjunta a lo sumo $p_{F_0}(x)p_{-G_0}(x-b)$ por asociación en sentidos opuestos de los incrementos independientes de las dos ramas desde $x$ hacia afuera. Basta la desigualdad para listas finitas por inducción en los incrementos, seguida de aproximación numerable, incluyendo los lados activos de cada intervalo. En esta cuenta se ha quitado el itinerario y se usan únicamente las leyes brownianas exactas del **primer** perfil.

El costo en masa $dw\,dv/(2\delta)$ es a lo sumo $C a_*^2/\delta$ por el par de intervalos mostrado. Al promediar en $b$ y sumar en $j$ resulta un costo a lo sumo
$$
     C a_*^4\delta^{-2}(1+a_*^2/q)\le C\lambda^{1.8406}.
$$
En efecto $6(0.4851)-0.99-0.08=1.8406$. La comparación de las aceptaciones usa §3 con los parámetros de las formas y traslaciones fijados. Su precio y las excepciones rápidas se multiplican por $2U$, que es polinómico en $l$. Se sigue (4), uniforme incluso en la cantidad de piezas de las formas.


## 5. Composición y retirada de los recortes

Con leyes independientes de $A,R$ formamos, para $s=0,d,\ldots,1$,
$$
       J(s)=\mathbb E\mu\{R_{-s,0}^\top f\le h\le
                                       -A_{s,1}^\top(-g)\}.
$$
El operador traspuesto toma el supremo en el punto final. A duración cero usamos la identidad. En particular $J(0)=\mathcal K(A;f,g)$ y $J(1)=\mathcal K(R;-g,-f)=\mathcal K(R;f,g)$ por cambio de signo, estacionariedad temporal y [290, (2)] en la ley de referencia. La finitud se comprueba abajo.

Para $s<1$ fijemos $F_1=R_{-s,0}^\top f$, $G_1=-A_{s+d,1}^\top(-g)$, y sea $J_*$ la expresión con $g_*=g(\cdot-b)+v$. Sin recortar, a cada $b,v$ fijos se tiene
$$
  J_*(s)-J_*(s+d)=\mathbb E\big[
    \mathcal K^+(F_1,G_*)-\mathcal K^-(F_1,G_*)\big],
       \qquad G_*=G_1(\cdot-b)+v,                                 \tag{6}
$$
con las dos orientaciones de §3 sin restricción en $w$. En la primera, $h'\le G_*$ equivale a $h\le-A_{s,s+d}^\top(-G_*)$. Se usa composición exacta y la igualdad en ley de $G_*$ con $-A_{s+d,1}^\top(-g_*)$ por traslado común de $b/h_K$ filas, entero a cualquier fase. En la segunda, $k=-z-\beta_d$ debe cumplir $R_{-s-d,-s}^\top F_1\le k\le G_*$ y rige la composición en la referencia. La ley de $k$ integrada en el nivel es $\mu$. Las formas exteriores son independientes de las losas centrales y de las entradas y ruidos. En particular la igualdad en ley no exige la estacionariedad temporal de $A$ en la unidad total.

Sea $D_0=l^{0.001}$ y supongamos ambas listas en posiciones y niveles de módulo $\le D_0$. Podemos aplicar (4) después de restringir las formas sin trasladar a $[-L_0/2,L_0/2]$, pues en los tiempos exteriores positivos $F_1$ es continua y $-G_1$ tiene una cantidad finita de celdas en el compacto. Se conservan los extremos incluidos del recorte y sus valores propios al hacer las pruebas por supremos. El costo en media de esa restricción y del corte $|h(x_0)|\le U$ es rápido para cada una de las orientaciones. Damos los detalles de uniformidad en el precio físico de esta retirada de N293 §3.

En lo que sigue $Z\ge1$ puede aumentar y conserva todos sus momentos acotados uniformemente. No depende del nivel. Se tiene simultáneamente
$$
  F_1(x),\ -G_*(x)
   \le C D_0+Z(1+D_0+|x|)^{1/4}-(|x|-C D_0)_+ .                    \tag{7}
$$
A tiempo cero basta la lista. Para $R$ a duración $t>0$ se usa [289, (2)] sobre pares de intervalos unitarios en las coordenadas divididas por $t^{2/3}$. Pesando por $(1+|i|+|j|)^{1/4}$ en sus índices se suman los momentos de orden mayor que ocho y se vuelve a multiplicar la altura por $t^{1/3}$. El descuento $(x-y)^2/t$ domina el requerido salvo constante. Para $A$ se usa directamente [361, (1)] en el horizonte $K$, con peso en el destino final de la lista. En la separación transversal hay una perturbación de a lo sumo $2K^{-2/3}$ por ambos pisos. Para $r$ el módulo de la separación en las coordenadas de (6), por las cotas de $\omega,\alpha$ y la duración regularizada $\le2$ queda un descuento de al menos $c_1\min(r^2,K^{1/3}r)-C\ge r-C'$ si $K$ es grande. La traslación horizontal o vertical es de módulo a lo sumo uno.

Los perfiles del paso sin el nivel satisfacen
$$
       |\beta_d(x)|+|P_d\beta_d(x)|\le Z(1+|x|)^{3/4}
$$
en ambas orientaciones. Para la corriente en cada intervalo unitario se cubre con $O(1/\lambda)$ ventanas de largo $\lambda$ y se usa [381, (3)] con factor $\sqrt\lambda$, o (3) de [289] y la estimación de la corriente en su prueba para la referencia. La norma del máximo de orden $p>2$ cuesta $C_p\lambda^{1/2-1/p}$. Se puede sumar con el peso indicado, y para el browniano usar reflexión en coronas diádicas.

En puntos deterministas $x_f,y_g$ de las respectivas listas, sin elegir por las realizaciones, valen
$$
      F_1(x_f)\ge-CD_0-Z,\qquad
              -G_*(y_g+b)\ge-CD_0-Z
$$
salvo en la segunda cota un fallo de acceso de probabilidad $\le Ce^{-c_2M^2 S}$. En efecto en las duraciones positivas se conserva el par diagonal en el punto de lista en su propia escala, usando [289, (2)] y el control con piso y acceso de [381, §2] para $S'=K(1-s-d)\ge S$ cuando hay losa exterior de OSBD. Los controles son uniformes por traslación del ancla. El factor de altura por pasar a las unidades totales es a lo sumo uno. Si la duración es cero no hay excepción.

Los dos puntos se conservan en el recorte. En acceso tanto las restricciones completas como las recortadas en las dos orientaciones imponen
$$
               |z|\le C D_0+C Z(1+D_0)^{3/4}.
$$
Cuando además $Z\le l^{0.001}$ se tiene $|z|\le C l^{0.002}$. Para $|x|\ge L_0/2-1$ el descuento de (7) domina entonces a todos los demás costos pues $0.001<0.01/4$. Toda restricción omitida se satisface, y $|h(x_0)|\le C(l^{0.002}+l^{0.0085})<U$. El costo de la parte restante en acceso es rápido por los momentos de $Z$ y la cota del intervalo de niveles.

En fallo la masa recortada cuesta a lo sumo $2U$. Para la masa completa conservamos el candidato de $F_1$ y tomamos en $-G_*$ la abscisa
$$
                         x=y_g+b+S'h_K.
$$
El índice en la fila inicial del intervalo exterior sin trasladar coincide exactamente con el final de $y_g$. Se puede permanecer en la fila con premio crudo al menos cero. El precio de la duración tras centrar y escalar es a lo sumo $C M K^{2/3}$. La distancia al origen es $O(D_0+K^{1/3})$, por lo cual el intervalo de niveles de la masa completa tiene en este argumento una mayorante de norma dos
$$
                        C(1+D_0+M K^{2/3})^2.
$$
El producto por $Ce^{-c_2 M^2 S/2}$ es rápido pues $K=l^{3/2}S$. En particular se aplica Cauchy–Schwarz **antes** de reemplazar la cota de fallo por un error rápido en $l$. Sin una relación superior entre las escalas, el orden arbitrario en $l$ aislado no permitiría pagar $M$. El mismo cálculo con las dos formas de $J(s)$, sin paso central, prueba la finitud, incluida la de los extremos.

## 6. Tasa final

De (4) y (6), tras condicionar en las formas exteriores,
$$
             \mathbb E_*|J_*(s)-J_*(s+d)|\le C\lambda^{1.8}.
$$
La suma con los mismos desplazamientos cuesta $C\lambda^{0.3}$ pues $m=\lambda^{-3/2}$. Para cada masa en los extremos volver de $g_*$ a $g$ cuesta, por la fórmula de §1, a lo sumo
$$
 \delta+\mathbb E\!\!\sup_{\substack{|x|,|y|\le D_0+1\\ |x-y|\le\delta}}
                                      |P\beta(x)-P\beta(y)|.
$$
El módulo al umbral $\lambda^{0.01}$ falla con costo rápido por [381, §4] en el horizonte $K$, o por [289, (3)] y reflexión. Se usa Cauchy–Schwarz con las cotas polinómicas del supremo reanclado. Con ello la diferencia en (1) es $\le C\lambda^{0.01}$ si $l$ es grande y $S\ge l^a$ para algún $a$ fijo. Sólo se requiere una precisión final fija, luego se pueden fijar antes de $a$ el grado de (3), los pasos de diferenciación y todas las pérdidas polinómicas.

Tomamos $0<\gamma<(1+2a/3)^{-1}$ y $m=\lfloor K^\gamma\rfloor$. Se cumple $S\ge l^a$ y para cualquier $0<\zeta<2\gamma/3000$ se tienen $K^\zeta\le D_0$ y $\lambda^{0.01}\le K^{-\zeta}$ a $K$ grande. Esto prueba (1). $\square$

La prueba conserva el factor de nivel completo en ambas orientaciones. Obtener de ella una comparación condicional sobre una entrada dada requiere controlar el costo de condicionar y de eliminar la dependencia del perfil de entrada fuera del conjunto observado.
