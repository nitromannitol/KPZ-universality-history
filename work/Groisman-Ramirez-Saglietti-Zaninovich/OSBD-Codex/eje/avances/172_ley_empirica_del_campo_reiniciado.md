# Ley empírica del campo reiniciado

**13 de diciembre de 2026.** Establecemos para la ley del directed landscape una versión en una sola realización de los relojes. La prueba incluye la uniformidad en las puntas y en los perfiles. Distinguimos una estimación cuantitativa para una prueba fija de la convergencia débil de las medidas empíricas como tales.

## 1. Enunciado

Conservamos los parámetros de [170, §1] y la muestra de [171, §1], con intervalo $I_0$ de $L$ índices. Escribimos
$$
                   Q_f=\frac{L}{K^{2/3}\Lambda^{10/3}},
                \qquad \Lambda=\log(2+n),\qquad
                   U_*=\{(x,s;y,t):s<t\}.
$$
Para el campo $Y_k'$ de [170] sea $\widehat Y_k'$ su interpolación multilineal en la malla $k^{-1}\mathbb Z^4$, asignando a los vértices inválidos o no finitos el valor cero en la escala normalizada. Se interpola en todo el espacio y se restringe a $U_*$. Para $Y_k$ y $Y_{k,S}$ se usa la misma convención. Las medidas
$$
                 \mu^f_{I_0}=\frac1L\sum_{k\in I_0}
                                      \delta_{\widehat Y_k'}
$$
viven en $C(U_*)$ con la topología uniforme en compactos. Sea $\mathcal L$ un directed landscape con la convención de [87].

Para cada $B\ge2$ fijo y función fija $F:C(\mathcal D_B)\to[-1,1]$ con constante de Lipschitz a lo sumo uno en norma uniforme, existe $\zeta>0$ según $a,b$ tal que para $Q_f\ge1$, salvo probabilidad $O_A(n^{-A})$,
$$
         |\mu^f_{I_0} F-\mathbb E F(\mathcal L)|
                     \le C_A\big(n^{-\zeta}+Q_f^{-1/3}\big).
                                                                    \tag{1}
$$
Se entiende la restricción a $\mathcal D_B$ en ambos términos. La cota es simultánea para todas las muestras de ese $n$ con los parámetros fijos indicados en [170, §1], tanto con $Y_k'$ de visitas como con el de OSBD. Se permite elegir el origen común, $T$, los intervalos, el tipo de campo y los perfiles según los relojes. El tipo y los perfiles pueden depender también de $k$, y los perfiles y las perturbaciones de las puntas. Todo es finito en el compacto sin piso en el acierto. En el mismo sentido se cumple
$$
          \max_{k\in I_0}\|Y_k'-\widehat Y_k'\|_B
            \le C_A\big(\Lambda K^{-1/3}
                                  +\sqrt\Lambda\,\ell^{-1/4}\big).
                                                                    \tag{2}
$$

Casi seguramente para $Q_f\to\infty$, uniformemente en esos datos,
$$
             \mu^f_{I_0}\ \Longrightarrow\ \operatorname{Ley}(\mathcal L)
                             \quad\text{en }C(U_*).                \tag{3}
$$
Se pueden usar en (3) mallas de paso tendiente a cero y unidades de OSBD sólo equivalentes a las nominales, con equivalencias uniformes en los índices de la muestra y los centros ajustados. Vale asimismo la convergencia conjunta de las medidas empíricas de cualquier número finito de opciones emparejadas para cada $k$ en la misma muestra, con el mismo $n$, origen e índices al vector de copias idénticas de $\mathcal L$.

## 2. Control del campo sin interpolar

Para $z,z'\in\mathcal D_{2B}$ denotemos por $\rho$ la distancia máxima entre coordenadas temporales y por $\xi$ la análoga espacial. Para el campo canónico de [170, (1)] afirmamos que con las mismas convenciones de probabilidad de (2) se tiene
$$
           |Y_k(z)-Y_k(z')|\le C_A\left(
                  \Lambda K^{-1/3}+\Lambda^{2/3}\rho^{1/3}
                                      +\sqrt{\Lambda\xi}\right). \tag{4}
$$
Si $\rho\ge1/(8B)$ basta la cota $C_A\Lambda^{2/3}$ para el supremo de $|Y_k|$ de [170, §5]. En otro caso cambiamos primero una coordenada temporal y luego la otra, de modo que las separaciones temporales se mantienen por encima de $1/(4B)$. Este cambio equivale a añadir o retirar una banda de $q\le1+k\rho$ filas con duración $q\ell_k$ y cambio de centro $qg(\ell_k)$ en módulo. Los casos $q=0$ no cuestan nada. Todas las pendientes efectivas involucradas son $\ell_k(1+O_B(k^{-1/3}))$. Por [169, (2)] el error en unidades del campo es a lo sumo
$$
       C_A\left(\Lambda k^{-1/3}+\Lambda^{2/3}(q/k)^{1/3}+q/k\right)
$$
por cambio.

Para el cambio espacial se aplica [169, (1)] con $H=w_k\xi$. La diferencia entre el apoyo efectivo y el del centro del campo cuesta $O_B(\xi)$ en unidades normalizadas, por [64, (1)] como en [170, §5]. Los otros errores dan $C_A(\Lambda/s_k+\sqrt{\Lambda\xi}+\xi^2)$. Los dos términos en $\xi,\xi^2$ se absorben al estar $\xi$ acotado. Esto demuestra (4) por unión polinómica sobre $k$ y los demás parámetros enteros.

Los vértices que intervienen en la interpolación sobre $\mathcal D_B$ están en $\mathcal D_{2B}$ para $n$ grande, y sus distancias al punto no superan $1/k$ en cada coordenada. Por (4) y convexidad el error del campo canónico es $O_A(\Lambda K^{-1/3})$. Por [170, (4)] sobre el compacto ampliado, aplicado al punto y a los vértices, se concluye (2).

## 3. Estimación de los promedios

Por [87, (1)] con $\nu$ suficientemente grande según $a,b$,
$$
        |\mathbb E F(\widehat Y_k)-\mathbb E F(\mathcal L)|
                                     \le C n^{-\zeta_0}             \tag{5}
$$
para cierto $\zeta_0>0$ y $n$ grande. En efecto se acopla el campo con el paisaje y se usa el error uniforme de [87] sobre $\mathcal D_B$ más el error de interpolación de §2, con el costo dos en las excepciones. El evento de §2 usa sólo la ley de los relojes.

En la construcción de [170] con $2B$ en lugar de $B$ sean ahora
$$
    S_0=\lceil K^{2/3}\Lambda^{7/3}\rceil,\qquad
    S_j=2^j S_0,\qquad 0\le j\le J=\lfloor\log_2 Q_f\rfloor .
$$
Para $n$ grande se cumple (2) de esa nota, pues $S_J\le2L/\Lambda\le K$. Sea $Z_{k,j}=F(\widehat Y_{k,S_j})$. Por (3) de la misma nota y convexidad en la interpolación,
$$
                |Z_{k,j}-F(\widehat Y_k)|\le C_A2^{-j/3}            \tag{6}
$$
conjuntamente con fallo de orden arbitrario. En la ley sin condicionar cada $Z_{k,j}$ tiene la media de $F(\widehat Y_k)$.

Aplicamos el cálculo de [171, §4]. En cada clase de residuos módulo $S_j$ hay al menos $c\Lambda Q_f/2^j$ términos, independientes entre índices distintos para los vectores de escalas hasta $j$. A escala cero se centran las variables acotadas por uno. En las siguientes escalas se truncan las diferencias $Z_{k,j}-Z_{k,j-1}$ a módulo $3C_A2^{-j/3}$, antes de restar sus medias. El truncamiento no las altera en (6), y cambia cada esperanza en una cantidad de orden arbitrario por ser las variables originales acotadas y la excepción del orden elegido. Aplicamos [171, (5)] con $x=C_A'\Lambda$ y $M=C_A''2^{-j/3}$, $v=M^2$ como en esa nota. El costo total para el promedio hasta la última escala, incluyendo la inicial, es a lo sumo
$$
         C_A\sum_{j=0}^J 2^{-j/3}
                    \left(\sqrt{2^j/Q_f}+2^j/Q_f\right)
                                \le C_A' Q_f^{-1/3}.
$$
Se ha hecho la unión polinómica en todos los parámetros enteros y clases, con exponente suficientemente grande para absorber también los cambios de esperanza. La diferencia de la última escala con $F(\widehat Y_k)$ se acota por (6) y la de éste con $F(\widehat Y_k')$ por [170, (4)]. Con (5) queda (1), tomando por ejemplo $\zeta<\min(\zeta_0,a/3,(1-b)/4)$. Al proyectar a los relojes originales se pueden conservar los eventos de (2), [170, (4)] y las estimaciones de promedios de $F(\widehat Y_k)$, todas en esos relojes.

## 4. Medidas empíricas como objetos aleatorios

El espacio $C(U_*)$ es polaco para la métrica dada por la suma en enteros $B\ge2$ de $2^{-B}\min(1,\|\cdot\|_B)$ en las diferencias. Se identifica con el cerrado de familias de restricciones compatibles en el producto de los $C(\mathcal D_B)$, pues los interiores de esos compactos agotan $U_*$. Hay por tanto una base numerable de abiertos dada por bolas de cada restricción, con centros en un conjunto denso numerable de su espacio y radios racionales. Para una bola $V$ de centro $h$ y radio $r$ en la restricción $B$, usamos las funciones de $g\in C(U_*)$
$$
               f_{V,j}(g)=\min(1,j(r-\|g-h\|_B)_+),\qquad j\ge1.
$$
Toda máxima finita de estas funciones es de Lipschitz sobre el compacto mayor involucrado y se le aplica (1) previa división por una constante. Hacemos la intersección numerable de los sucesos casi seguros de convergencia por Borel–Cantelli. Para cualquier abierto se aproxima su indicador por abajo por máximos finitos crecientes de las funciones de bolas contenidas en él. El límite inferior para su masa empírica en toda sucesión $Q_f\to\infty$ domina la correspondiente probabilidad límite por convergencia monótona. Por el criterio de los abiertos para la convergencia débil se obtiene (3), simultáneamente en todas las elecciones. La uniformidad puede leerse en cualquier distancia que metriza la convergencia débil, por contradicción mediante una sucesión. Con selecciones medibles, las medidas empíricas son aleatorias por la medibilidad de los vértices y de la interpolación.

Para extender el resultado tomemos una realización del evento simultáneo y cualquier sucesión admisible. Los campos canónicos interpolados forman medidas empíricas convergentes en $C(U_*)$ y por tanto una familia tensa. Para cada $\epsilon>0$ un mismo compacto de funciones contiene una proporción al menos $1-\epsilon$ de esos campos en cada muestra de la sucesión. Sus restricciones a $\mathcal D_{2B}$ son equicontinuas y uniformemente acotadas para cada $B$.

En [59, (1)] con unidades equivalentes, se evalúa el campo de unidades nominales en $x,y$ multiplicados por la razón de las unidades espaciales, y se multiplica la altura centrada por la razón inversa de las unidades verticales. Es el cambio exacto, incluidas las perturbaciones de las puntas y el centro. En el compacto ampliado el campo crudo nominal está uniformemente próximo al canónico interpolado por (2) y [170, (4)], para toda selección de perfiles. Cambiar las posiciones por $o(1)$ y los valores por un factor $1+o(1)$ cuesta entonces $o(1)$ en $\mathcal D_B$ para los índices en el compacto de funciones. Lo mismo vale al interpolar en cualquier malla de paso $o(1)$ por la equicontinuidad en los vértices vecinos. Para las visitas sólo se necesita este último argumento. Los índices restantes tienen proporción $\le\epsilon$. Truncando primero la suma que define la métrica y haciendo luego $\epsilon\downarrow0$, el promedio de la distancia al campo canónico interpolado tiende a cero. El mismo razonamiento vale para la distancia en un producto finito al vector diagonal de dicho campo. Esto da las extensiones de (3) mediante pruebas acotadas de Lipschitz.
