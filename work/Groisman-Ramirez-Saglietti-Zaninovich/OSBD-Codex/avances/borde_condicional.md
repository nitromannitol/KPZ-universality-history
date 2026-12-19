# Integración por partes en el borde de salida

**Resultado parcial bajo (CU).** La forma de [objetivo.md](objetivo.md) §39 controla sin pérdida en el largo del bloque la covarianza con la parte que se descubre al revelar el reloj de la fila de salida, incluso para observables de las historias. Se obtiene una densidad de flujo explícita a través de cada valor negativo del gradiente en el borde. Para la parte ya predecible a partir de las filas anteriores no se ha probado (BordeNegativo).

## 1. Enunciado y muestreo

Fijamos el equilibrio ordinario de la recta a pendiente $s$ en un compacto interior ampliable, y $\mathcal F_i$ generada por los relojes de las filas $\le i$ hasta tiempo cero. Las constantes son locales en la pendiente. Observamos $\eta_1,\ldots,\eta_n$ a tiempo cero. Se usa la causalidad de [A] (Cola) y [prediccion_fila.md](prediccion_fila.md) §2. En concreto la corriente en incrementos de cada fila hasta cero y los gradientes hasta esa fila usan sólo $\mathcal F_i$. El reloj de la fila $n$ es independiente de $\mathcal F_{n-1}$.

Para $1\le b<q<\infty$ y cualquier observable $\phi$ de norma $q$ finita existe una variable $D_\phi$, medible en $\mathcal F_{n-1}$ y $\eta_n$, con
$$
 \boxed{\begin{aligned}
 \mathbb E_s[(\phi-\mathbb E_s[\phi\mid\mathcal F_{n-1}])g]
                  &=-\mathbb E_s[D_\phi\,\nabla_n g],\\
 \|D_\phi\|_b&\le C_{K,b,q}\|\phi\|_q
 \end{aligned}}
\tag{BordeCondicional}
$$
para toda función acotada $g$ de los gradientes del bloque. Sirve también para $g$ acotada y medible en $\mathcal F_{n-1}$ y $\eta_n$, donde $\nabla_n$ aplica únicamente el cambio $\eta_n\mapsto\eta_n-1-\eta_n^+$ sin tocar la historia anterior. Es una identidad exacta de integración por partes, sin centrar $\phi$ en una ley posterior a una marca. Para cada $\phi$ con momentos de todo orden la densidad tiene todos los momentos finitos, uniformes en $n$ si lo son los de $\phi$.

La historia $\mathcal F_{n-1}$ contiene los relojes previos de las filas a la izquierda. La proyección de $\phi$ en el primer miembro se hace con esa información completa. No se afirma aquí que pueda reemplazarse por el condicionamiento en los gradientes terminales de las filas anteriores.

## 2. Un máximo de Poisson y el costo de pasar un nivel

Escribimos $W=-\eta_n$, $B(u)=h_{n-1}(0)-h_{n-1}(-u)$ para $u\ge0$ y $N$ para el reloj de $n$ leído en edades positivas. Por [A] (Cola),
$$
           W=\max_{u\in N}\{N(0,u]-B(u)\}.
\tag{EdadSalida}
$$
La marca en $u$ se cuenta una vez. Se toma el máximo sólo en épocas de $N$, por lo que **no** se agrega el candidato cero. Es posible que $W<0$. No hay simultaneidad con la fila de entrada. La ley de los grandes números de la entrada y la del reloj, con $v(s)>1$, garantizan que el máximo se alcanza en una lista finita de marcas. Sea $\tau$ la mayor edad en esa lista ganadora.

Se cumple
$$
           \mathbb E_s e^{c|W|}+\mathbb E_s e^{c\tau}\le C_K
\tag{ColaSalida}
$$
para algún $c>0$ local. Para $|W|$ se usa [F] (EspP) en longitud uno a potencia disponible, por ejemplo [G] (Pol). Para el otro término fijemos $a>0$ con $1+4a\le\inf_{s\in K}v(s)$. Si $\tau\ge T$ y $W\ge-aT$, en algún entero $j\ge\lfloor T\rfloor$ se cumple
$$
               N(0,j+1]-B(j)\ge-aT.
$$
Para $j$ grande esto exige una desviación de al menos una constante por $j$ por encima de la media en el reloj o por debajo en la entrada. La primera tiene costo exponencial por Chernoff, la segunda por [G] (LinQ) para la corriente ordinaria de la fila anterior. Se suma en $j$ y se usa la cota de $|W|$ para el otro evento. También basta en todo lo que sigue la finitud uniforme de los momentos de cualquier orden de $\tau$. Para esa versión, en lugar de (LinQ) se puede usar sólo el puente desde el desplazamiento $\lfloor v'(s)j\rfloor$ y [F] (Pu), (ParPu), (EspP) como en [mascaras_multiples.md](mascaras_multiples.md) §2.

Condicionamos en $\mathcal F_{n-1}$, fijando $B$. Estudiamos la variación de la indicadora de $W>k$ para un entero $k\ge1$. Al insertar una marca a edad $u$ el conteo de las marcas posteriores a ella en el orden de edades sube una unidad. El candidato nuevo tiene valor $1+N(0,u)-B(u)$. Si hay alguna marca de edad menor que $u$, al tomar la última en ese orden, el valor del nuevo candidato es a lo sumo el de esa marca más uno, por monotonía de $B$. Si no hay ninguna el candidato vale a lo sumo uno. Así la indicadora de $W>k$ sólo puede cambiar cuando $W=k$. En tal configuración, cualquier inserción con $0<u<\tau$ eleva en uno el antiguo máximo de edad $\tau$. Para $u>\tau$ el candidato nuevo todavía podría elevar el máximo si no hubiera otras marcas entre $\tau$ y $u$ y no hubiera llegado entrada adicional en ese lapso. Debemos por tanto pagar también la espera posterior a la última marca ganadora.

En lo que sigue sea $\widehat\tau$ la primera edad de marca de $N$ **estrictamente mayor** que $\tau$. Para $u>\widehat\tau$, los viejos candidatos de edad mayor que $u$ tenían valor a lo sumo $k-1$ y el nuevo se compara con la marca inmediatamente anterior, también de edad estrictamente mayor que $\tau$. Por ello el conjunto de edades que cambian la indicadora está contenido en $(0,\widehat\tau]$ si $W=k$. Así obtenemos
$$
 \boxed{\displaystyle
 \mathbb P_s(W>k\mid\mathcal F_{n-1})
 \ \mathbb P_s(W\le k\mid\mathcal F_{n-1})
        \le \mathbb E_s[\widehat\tau\mathbf1_{\{W=k\}}\mid\mathcal F_{n-1}].}
\tag{FlujoNivel}
$$
La espera adicional queda acotada por $\mathbb P_s(\widehat\tau>2T)\le\mathbb P_s(\tau>T)+e^{-T}$, sin utilizar que $\tau$ sea parada. Aplicamos la desigualdad de Poincaré para el Poisson condicional de tasa uno en las edades a la indicadora. Su varianza es el producto del lado izquierdo y se mayoriza por la integral de las probabilidades de cambio al insertar una marca. Para recordar la justificación de esta desigualdad, se puede usar la expansión de [objetivo.md](objetivo.md) §34.2 con los relojes de una sola fila. En una ventana finita, el costo de inserción integrado de cada grado positivo es la norma al cuadrado multiplicada por el grado. Para la media condicional en las marcas hasta una edad finita se aplica Jensen a los cambios por inserción en esa ventana, pues las marcas siguientes son independientes. Se pasa al límite por convergencia en segunda norma. Esto prueba (FlujoNivel).

## 3. Resolución de la ecuación en la última coordenada

Usamos $\mathcal G=\mathcal F_{n-1}$. Escribimos $\mathbb E_*$ para esperanza condicional en $\mathcal G$ y $P_j=\mathbb P_s(W=j\mid\mathcal G)$ para $j\in\mathbb Z$. El asterisco representa aquí un condicionamiento ordinario, sin cambio de muestreo. La actualización en la fila $n$ cambia $W=j$ en
$$
       T(j)=1\quad(j\le0),\qquad T(j)=j+1\quad(j\ge1).
$$
Definimos la masa centrada $\nu_j=\mathbb E_*[(\phi-\mathbb E_*\phi)\mathbf1_{\{W=j\}}]$. Su suma es cero. Tomamos
$$
 D_\phi(j)=
 \begin{cases}
       \nu_j/P_j,&j\le0,\\[1mm]
       -\sum_{l>j}\nu_l/P_j,&j\ge1,
 \end{cases}
 \qquad D_\phi=D_\phi(W),
\tag{DensidadSalida}
$$
con valor cero si el denominador es cero. Para $j\ge1$ con $P_j=0$ el numerador se anula por (FlujoNivel), pues entonces $W>j$ es condicionalmente nulo o seguro. Los términos $j\le0$ tampoco requieren asignar masa a un valor ausente. Para una prueba $g$ como en §1 la suma de los términos
$$
         P_jD_\phi(j)\big(g(j)-g(T(j))\big)
$$
tiene coeficiente $\nu_j$ para cada $g(j)$. En el sitio $1$ se restan todos los flujos de $j\le0$ y para $j>1$ se resta el del predecesor. La integrabilidad absoluta para $g$ acotada se deduce de la cota que sigue.

Para $j\le0$ basta Jensen condicional y la norma de $\phi$. Para $j\ge1$ sea $u_j=\mathbb P_s(W>j\mid\mathcal G)$ y $A=(\mathbb E_*|\phi|^q)^{1/q}$. Por Hölder condicional,
$$
 \left|\sum_{l>j}\nu_l\right|
 =\left|\mathbb E_*\left[\phi(\mathbf1_{\{W>j\}}-u_j)\right]\right|
          \le 2 A\big(u_j(1-u_j)\big)^{1-1/q}.
$$
Aplicando (FlujoNivel), con $L_j=\mathbb E_s[\widehat\tau\mid\mathcal G,W=j]$ en los átomos de masa positiva, se obtiene
$$
               |D_\phi(j)|\le 2 A L_j^{1-1/q} P_j^{-1/q}.
$$
Para sumar sin perder el rango de exponentes fijamos $a=1-b/q>0$ y $d=b(1-1/q)$. Se tiene
$$
 \mathbb E_s |D_\phi|^b\mathbf1_{\{W\ge1\}}
         \le 2^b\mathbb E_s\left[A^b\sum_{j\ge1} P_j^a L_j^d\right].
$$
Por Jensen en el átomo y Cauchy–Schwarz,
$$
 \left\|P_j^a L_j^d\right\|_{1/a}
   =(\mathbb E_s P_j L_j^{d/a})^a
   \le \big(\mathbb E_s[\widehat\tau^{d/a}\mathbf1_{\{W=j\}}]\big)^a
   \le C_{K,b,q}\mathbb P_s(W=j)^{a/2}.
$$
Aquí $d/a\ge1$ porque $b\ge1$. La suma de las normas converge uniformemente por (ColaSalida). Hölder con $\|A\|_q=\|\phi\|_q$ prueba (BordeCondicional).

En particular para $f(\eta_n)=1+\eta_n^+$ se tiene explícitamente
$$
               D_f(j)=
 \begin{cases}
       -j-\mathbb E_*\eta_n^+,&j\le0,\\[1mm]
       (\mathbb E_*\eta_n^+)\,\mathbb P_s(W>j\mid\mathcal G)/P_j,&j\ge1
 \end{cases}
$$
en los átomos de masa positiva.

## 4. Consecuencias para el predictor de etiqueta

Para cualquier $1<a<2$ la dualidad en (BordeCondicional), con $b=2$ y $q=a/(a-1)$, da
$$
   \|g-\mathbb E_s[g\mid\mathcal F_{n-1}]\|_a
                          \le C_{K,a}\|\nabla_n g\|_2 .
\tag{PoincareSalida}
$$
Por otro lado, si $g=Q_n$ es el predictor de [objetivo.md](objetivo.md) §39 y $\phi=f(\eta_n)$, la parte del promedio de (RespuestaEtiqueta) que se obtiene al restar de $\phi$ su proyección en $\mathcal F_{n-1}$ en cada ley por separado cuesta $\le C_K\sqrt{d_n}$. Para verlo se suma la identidad en ambas pendientes, con sus respectivas densidades, y se usa (InformacionSitio).

Por tanto en un fallo con los índices de (EtiquetaLenta) la covarianza grande se conservaría al reemplazar la actividad $\phi$ en cada ley por
$$
     \mathbb E_s[\phi\mid\mathcal F_{n-1}]
        =\mathbb E_N f\big(A(0)-U_N A(0)\big),
$$
donde $A$ es la corriente de entrada en la fila $n-1$ y se integra el reloj de la última fila. En efecto el error es $O(N_j^{-1/2})=o(\delta_j)$ para los índices con $d_n\le C/N_j$, que se pueden elegir en al menos la mitad del intervalo por sumabilidad. Este resto se expresa con un mismo funcional de la corriente para ambas pendientes.

La estimación de borde se obtuvo para la parte de la señal que descubre la última fila. Una dificultad al intentar repetirla es que después de proyectar $g$ en $\mathcal F_{n-1}$ la función resultante puede depender de la trayectoria de entrada previa, además de los gradientes terminales. La comparación entre los dos valores de la proyección ante una marca insertada en el instante final no controla esa dependencia histórica. Tampoco se puede deducir directamente (FlujoNivel) para una subinformación de $\mathcal F_{n-1}$ por Jensen, pues el producto de las probabilidades complementarias es cóncavo.


## 5. Inserción de marcas en el instante terminal sin costo de volumen

**Resultado independiente.** Sea $\mu$ cualquier ley estacionaria en la recta para la dinámica de marcas de OSBD, sin hipótesis de presión. Escribimos $S_i$ para la acción sobre medidas por imagen por $\Phi_i$. Sea $w=(i_1,\ldots,i_m)$ una palabra fija de $m\ge1$ sitios, posiblemente repetidos, y $S_w=S_{i_m}\cdots S_{i_1}$. A cada letra le asignamos un intervalo $I_j\subset(0,1)$ de longitud $l_j>0$. Pedimos que $I_j$ preceda a $I_k$ sin solaparse si $j<k$ y $|i_j-i_k|\le1$. Entonces
$$
 \boxed{\qquad S_w\mu\ll\mu,\qquad
     \left\|\frac{dS_w\mu}{d\mu}\right\|_{L^q(\mu)}
                 \le (Cq^3)^m\prod_{j=1}^m l_j^{-(1-1/q)}
                          \quad(1\le q<\infty).\qquad}
\tag{PalabraTerminal}
$$
La constante es numérica. La cota es independiente del volumen observado y vale también en el anillo, usando la distancia del anillo. Se trata de insertar marcas deterministas en el instante final, sin evolución entre ellas. No se supone reversible la dinámica.

En particular siempre podemos tomar $l_j=1/m$. Si los sitios son todos distintos y no vecinos, se puede usar $l_j=1$ para cada uno. Más generalmente separamos las letras en componentes conexas del grafo que une pares a distancia a lo sumo uno. En cada componente $a$ sea $H_a$ el largo máximo de una sucesión cronológicamente creciente de letras consecutivamente a distancia a lo sumo uno. Podemos usar $l_j=1/H_a$ para las letras de esa componente. Basta asignar a cada letra la posición, entre $1$ y $H_a$, dada por el máximo largo de una de esas sucesiones que termine allí. Los intervalos abiertos de la partición correspondiente tienen las precedencias requeridas. Para toda proyección medible de la configuración terminal la cota se conserva por Jensen.

### 5.1. Aproximación en variación total

Denotamos el semigrupo actuando en medidas por $P_t^*$ y escribimos formalmente $L^*=\sum_i(S_i-I)$. Para una palabra $w$ sólo influyen en el conmutador los sitios vecinos de alguna de sus letras, pues $\Phi_i,\Phi_j$ conmutan si $|i-j|>1$. Por estacionariedad,
$$
       L^*S_w\mu
            =\sum_{i:\operatorname{dist}(i,w)\le1}(S_i S_w-S_w S_i)\mu .
\tag{ConmutadorPalabra}
$$
Interpretamos la identidad inicialmente en pruebas cilíndricas acotadas. Para cada prueba son finitas las sumas en ambos términos antes de usar estacionariedad, pues componer con una palabra conserva la localidad. El miembro derecho identifica una medida finita de variación total a lo sumo $6m$. Iterando $k$ veces se obtiene una combinación de imágenes por palabras de largo $m+k$ con suma de valores absolutos de los coeficientes a lo sumo
$$
                 B_{m,k}=6^k m(m+1)\cdots(m+k-1),\qquad B_{m,0}=1.
$$

Justificamos el uso de esta cuenta en el semigrupo incluso en la recta. Para una prueba cilíndrica acotada $F$, la identidad hacia atrás es
$$
     \int F\,d(P_t^*S_w\mu-S_w\mu)
              =\int_0^t\!\int P_u F\,d(L^*S_w\mu)\,du .
\tag{DuhamelPalabra}
$$
En efecto se puede pasar de volúmenes finitos que actúan sólo con los relojes en $[-M,M]$ y dejan las otras filas congeladas. Para una prueba en $[a,b]$, $P_u^{(M)}F$ converge uniformemente a $P_u F$ en intervalos acotados de tiempo, pues el efecto del corte requiere una cadena de orden $M$ en el tiempo disponible. La diferencia $P_u^{(M)}F\circ\Phi_i-P_u^{(M)}F$ es nula para $i>b$ y está acotada por $2\|F\|_\infty$ multiplicado por la probabilidad de una cadena de al menos $(a-i-1)^+$ marcas sucesivas, que se acota por $T^\ell/\ell!$ para $\ell=(a-i-1)^+$ y $u\le T$. Al aplicar (ConmutadorPalabra) a $P_u^{(M)}F$ se repone en el generador el término en la frontera izquierda si faltaba, con costo que tiende a cero por esta misma cota. En detalle, $P_u^{(M)}F$ sólo depende de $[-M,M+1]$ para $M$ grande. La actualización en $-M-1$ puede cambiar el valor sólo si la alteración en $-M$ se propaga hasta $a$, y la actualización en $M+1$ no influye. Esto prueba (DuhamelPalabra) al pasar al límite en la ecuación hacia atrás del volumen finito. Como las pruebas cilíndricas determinan las medidas, es una identidad de medidas. No se necesita continuidad en variación total del semigrupo sobre todas las medidas.

En particular, usando (DuhamelPalabra) para cada palabra que aparece al iterar, $P_t^*S_w\mu$ tiene expansión de Taylor de orden $k-1$ con coeficientes $(L^*)^j S_w\mu/j!$ y resto de variación total $\le B_{m,k}t^k/k!$. La normalización de la variación total aquí es la masa de la medida de variación.

### 5.2. Dilatación de los tiempos de inserción y extrapolación

Tomamos $u_j\in I_j$ distintos. Insertamos la letra $j$ en el tiempo $hr(u_j-1)$ anterior al instante de observación cero, con $0<h\le1$, $0<r\le1$. Ordenando en tiempo, las letras forman una permutación $\widetilde w$ de $w$. Por las precedencias requeridas las inversiones son siempre de letras que conmutan, así que $S_{\widetilde w}=S_w$. Sean $hr t_j$ los huecos entre las marcas en ese orden y desde la última hasta cero. Aquí $t_j\ge0$, $\sum_j t_j\le1$, y los $t_j$ no dependen de $h,r$. La ley terminal es
$$
  V(hr)=P_{hr t_m}^* S_{\widetilde i_m}\cdots P_{hr t_1}^* S_{\widetilde i_1}\mu .
$$

Se puede sustituir $V(hr)$ por un polinomio en $hr$ de grado menor que $k$, con término constante $S_w\mu$ y error de variación total
$$
       \le B_{m,k}\frac{(hr\sum t_j)^k}{k!}
       \le 2^m(12h)^k .
\tag{ErrorDilatacion}
$$
Se empieza por el primer hueco y se retienen todas las potencias de grado menor que $k$. Se propaga el resto por contracciones en variación total. Se continúa en orden con cada término retenido, desarrollando en el próximo hueco hasta que el grado total del resto sea $k$. Si un término aporta $a_j$ aplicaciones del generador en el hueco $j$, antes de esa etapa las palabras tienen largo a lo sumo $m+\sum_{i<j}a_i$. Así para cada resto se paga a lo sumo el producto $B_{m,k}$ multiplicado por $\prod_j (hr t_j)^{a_j}/a_j!$, con ceros en los huecos siguientes al primer resto. Sumando sobre $\sum_j a_j=k$ se obtiene la primera cota. La segunda usa $\binom{m+k-1}k\le2^{m+k}$.

Para $q>1$ fijamos $k=\lceil4mq\rceil$ y $\epsilon=(2q)^{-2}$. Existe una medida de signo variable $\beta$ en $[\epsilon,1]$ con
$$
  \int r^j\,d\beta(r)=\mathbf1_{\{j=0\}}\quad(0\le j<k),
                       \qquad |\beta|([\epsilon,1])\le C^m .
$$
En efecto, después de cambiar afínmente $[\epsilon,1]$ a $[-1,1]$ se interpola el valor en $x_0=-(1+\epsilon)/(1-\epsilon)$ mediante los nodos $x_j=\cos(j\pi/(k-1))$, $0\le j<k$. Los coeficientes de Lagrange en $x_0$ alternan en signo, coincidiendo salvo un signo global con los signos de $T_{k-1}(x_j)$, donde $T_d(\cos z)=\cos(dz)$. Por interpolación de ese mismo polinomio su suma en valor absoluto es
$$
 |T_{k-1}(x_0)|=\cosh\left((k-1)\log\frac{1+\sqrt\epsilon}{1-\sqrt\epsilon}\right)
                    \le \exp(C k/q)\le C_1^m .
$$
La imagen inversa de la medida en esos nodos sirve para $\beta$.

Promediamos $V(hr)$ en los $u_j$ uniformes independientes en sus intervalos e integramos en $r$ con $\beta$. Obtenemos una medida $\sigma_h$ con
$$
       |\sigma_h-S_w\mu|(\Omega)\le C^m(12h)^k.
\tag{ErrorPalabra}
$$

### 5.3. Conteo de Poisson y paso al límite

La medida $\sigma_h$ tiene densidad $R_h$ respecto de $\mu$. En efecto, para $r$ fijo la fórmula de Mecke en los $m$ intervalos de inserción da la densidad del promedio en los $u_j$ como
$$
       \mathbb E_\mu\left[\prod_{j=1}^m\frac{Z_j}{hr l_j}
                                \,\middle|\,\eta(0)\right],
$$
donde $Z_j$ cuenta las marcas del reloj $i_j$ en $hr(I_j-1)$. Se parte de $\mu$ en $-h$, antes de la primera marca impuesta sigue habiendo equilibrio y la configuración de llegada sin marcas impuestas tiene ley $\mu$. Los $Z_j$ son Poisson independientes de medias $hr l_j$, pues incluso para letras iguales se usaron intervalos disjuntos. La fórmula se obtiene también por la ley de las posiciones uniformes dado el conteo y la relación $\mathbb P(Z=z-1)=z\mathbb P(Z=z)/\mathbb E Z$ para $z\ge1$.

Si $Z$ es Poisson de media $0<\lambda\le1$ entonces $\|Z\|_p\le Cp\lambda^{1/p}$ para $p\ge1$, por $z^p\le (p/e)^p e^z$ y $\mathbb E[e^Z\mathbf1_{\{Z>0\}}]\le C\lambda$. Por independencia, Jensen y la cota de $\beta$,
$$
          \|R_h\|_p\le (Cp)^m
             \left(\frac{(2q)^{2m}}{h^m\prod_j l_j}\right)^{1-1/p}.
$$
Al hacer $h\downarrow0$ en (ErrorPalabra) ya resulta la continuidad absoluta de $S_w\mu$. Para obtener la cota de norma hacemos $h=2^{-a}/24$, $a=0,1,\ldots$. Las diferencias $R_h-R_{h/2}$ tienen primera norma $\le C^m(12h)^k$. Usamos la cota anterior con $p=2q$ e interpolamos con parámetro $\lambda=1/(2q-1)$ tal que $1/q=\lambda+(1-\lambda)/p$. Se cumple $(1-\lambda)(1-1/p)=1-1/q$ y $k\lambda-m(1-1/q)\ge m$. En consecuencia
$$
      \|R_h-R_{h/2}\|_q
           \le (Cq^3)^m\,2^{-am}\prod_j l_j^{-(1-1/q)}.
$$
La misma cota sin el factor geométrico para $R_{1/24}$ se obtiene usando directamente $p=q$. La suma concluye (PalabraTerminal), siendo el caso $q=1$ inmediato.

En particular,
$$
 \|g\circ\Phi_i\circ\Phi_w-g\circ\Phi_w\|_a
          \le C_{m,a}\|\nabla_i g\|_2,\qquad 1\le a<2 ,
\tag{CostoPalabra}
$$
donde $\Phi_w=\Phi_{i_m}\circ\cdots\circ\Phi_{i_1}$. Es Hölder con (PalabraTerminal). Por suma se puede pagar un número fijo de pasos, incluso si la elección entre un número acotado de palabras fijas depende de la configuración. La cota no da por sí sola control uniforme para palabras de largo divergente.

## 6. Paso a los gradientes terminales por dos actualizaciones de borde

**Resultado parcial bajo (CU).** Sea $n\ge2$ y sea $\mathcal G$ cualquier sigma-álgebra intermedia con
$$
  \sigma(\eta_1,\ldots,\eta_{n-1})\subseteq\mathcal G\subseteq\mathcal F_{n-1}.
$$
Se tienen $a>1$ y $C<\infty$ locales en la pendiente, independientes de $n$ y de $\mathcal G$, tales que para toda prueba acotada del bloque,
$$
       \boxed{\displaystyle
       \|g-\mathbb E_s[g\mid\mathcal G]\|_a
                  \le C(\|\nabla_{n-1}g\|_2+\|\nabla_n g\|_2).}
\tag{BordeTerminal}
$$
Esto extiende (PoincareSalida) con un exponente posiblemente menor y pagando dos sitios de energía. La prueba no proyecta el producto de probabilidades de (FlujoNivel). Se controla por separado la cola situada por encima de un umbral que depende del penúltimo gradiente. Por debajo de ese umbral dos actualizaciones conducen a un estado común, y la densidad después de la primera está controlada por (PalabraTerminal).

### 6.1. Probabilidad de sobrevivir bajo la barrera de entrada

Mantenemos $W,N,B$ de §2 y escribimos $b=\eta_{n-1}(0)$. En esta sección $N$ es siempre el reloj de la fila $n$ en edades, $A$ el de $n-1$. Para $t\ge0$, fijada $\mathcal F_{n-1}$, sea
$$
 V(t)=\mathbb P_{\widetilde N}
  \{\widetilde N(0,x]\le B(t+x)-B(t)\ \text{para todo }x\ge0\},
$$
con $\widetilde N$ un nuevo proceso de Poisson de tasa uno. Los incrementos en edades pueden tomarse continuos a derecha, pues las marcas de las dos filas no son simultáneas. Sea $T_k$ la primera edad de marca de $N$ que alcanza el nivel $k$ en (EdadSalida), con valor $+\infty$ si no existe. Para $k\ge1$ se tiene $\{T_k<\infty\}=\{W\ge k\}$ porque los saltos ascendentes son unitarios. Dada la barrera, $T_k$ es parada de $N$. La independencia después de la parada da
$$
  P_k:=\mathbb P(W=k\mid\mathcal F_{n-1})
      =\mathbb E_N[\mathbf1_{\{T_k<\infty\}}V(T_k)].
\tag{PasoNivel}
$$

Afirmamos que existen $\delta_0>0$, $d>0$ uniformes en el compacto tales que
$$
  \mathbb E_s[\mathbf1_{\{b\le k,\ T_k<\infty\}}\,V(T_k)^{-1-\delta_0}]
                         \le C e^{-d k}\qquad(k\ge1).
\tag{SupervivenciaInversa}
$$
El corte $b\le k$ es esencial en el argumento. Por Mecke en el reloj $N$ basta acotar la integral en $t>0$ de
$$
     \mathbb E_s[\mathbf1_{E_{t,k}}V(t)^{-1-\delta_0}],
\qquad E_{t,k}=\{ b\le k,\ B(t)=N(0,t]+1-k\}.
$$
En efecto la marca impuesta en $t$ se suma como el uno y se olvida que ha de ser la primera que alcanza el nivel.

Fijemos $\alpha>0$ con $1+5\alpha<\inf_{s\in K}v(s)$ y un entero grande $L$ a elegir después. Para $r\in\{0,L,2L,\ldots\}$ definimos
$$
 A_j=A(t+(j-1)L,t+jL],\qquad
 Z_r=\prod_{j=1}^{r/L}\frac{1}{F_L(A_j)},\qquad
 F_L(m)=\mathbb P\{\operatorname{Pois}(L)\le m\}.
$$
Sea $R$ el menor múltiplo **positivo** de $L$ tal que $B(t+x)-B(t)\ge(1+\alpha)x$ para todo $x\ge R$. Es finito casi seguramente por la ley de los grandes números. Si $R=r+L$, entonces
$$
                     V(t)\ge c_\alpha e^{-L}Z_r^{-1}.
\tag{BloquesAtrasados}
$$
Para verlo, imponemos que $\widetilde N$ tenga cero puntos en el primer bloque de largo $L$ y a lo sumo $A_j$ en el bloque $j+1$ hasta $R$. Así $\widetilde N(0,x]$ no supera el conteo de $A$ en $(t,t+x]$ para $x\le R$. Cada marca de entrada aporta por lo menos uno a $B$, por lo que esto alcanza. La probabilidad de estas condiciones es $e^{-L}/Z_r$. Con esas restricciones el conteo hasta $R$ es estocásticamente menor que un Poisson de media $R$, por truncamiento superior de variables independientes. Por ello con probabilidad al menos $1/2$ es $\le(1+\alpha/2)R$ para $L$ grande. Desde allí se usa un Poisson nuevo. Por la ley de los grandes números el supremo de su conteo menos $(1+\alpha)$ por el tiempo es finito casi seguramente, luego es $\le\alpha R/2$ con probabilidad al menos $1/2$ aumentando $L$ de ser necesario. Esto demuestra (BloquesAtrasados).

Para $p\ge1$, por independencia y $F_L(0)=e^{-L}$,
$$
 \mathbb E_s Z_r^p
       \le \exp\left[\left(p-1+\frac{\log(1+L)}{L}\right)r\right].
\tag{MomentoBloques}
$$
En efecto $\mathbb E[1/F_L(A_j)]\le1+L$. El primer término de la suma en $m$ vale uno y los siguientes son
$(F_L(m)-F_L(m-1))/F_L(m)\le\log(F_L(m)/F_L(m-1))$. Para la potencia adicional usamos $F_L(m)^{1-p}\le e^{L(p-1)}$.

### 6.2. Absorción del costo de los bloques

Primero se tiene, con constantes independientes de $L,p,r$,
$$
 \mathbb E_s[Z_r^p\mathbf1_{E_{t,k}}]
              \le C e^{-c(t+k)}\mathbb E_s Z_r^p .
\tag{EntradaLenta}
$$
En efecto ampliamos el evento a $B(t)\le N(0,t]+1-k$. La probabilidad sin peso de éste es a lo sumo $Ce^{-c(t+k)}$ por (LinQ) y Chernoff si $k\le 3(t+1)$, usando $v>1$, y por Chernoff en $N$ si $k>3(t+1)$. Su indicadora es creciente al insertar puntos de $A$ en $(t,t+r]$ en edades. Fijando la entrada de $n-2$, esas inserciones sólo pueden aumentar la altura de $n-1$ en $-t$. La altura en cero, como función de ese valor inicial con los otros datos fijos, es no decreciente y $1$-Lipschitz por las actualizaciones. Por ello el incremento $B(t)$ sólo puede disminuir. Este argumento usa (Cola) con la altura de $n-2$ anclada independientemente del reloj $A$. Ahora se fija todo salvo $A$ en esos bloques. Dadas sus cantidades de puntos, sus posiciones son uniformes independientes antes de ordenar. Agregar posiciones uniformes muestra que la probabilidad del evento ampliado es creciente en cada conteo. El producto $Z_r^p$ es decreciente en ellos. La desigualdad de covarianza de funciones de sentidos opuestos de variables independientes da (EntradaLenta), aplicándola sucesivamente en cada coordenada. El factor $\mathbb E_s Z_r^p$ es determinista al fijar los demás datos.

Segundo, para $r\ge C_0(t+1)$ se tiene
$$
 \mathbb E_s[Z_r^p\mathbf1_{E_{t,k}}\mathbf1_{\{R>r\}}]
                   \le C e^{-c r}\mathbb E_s Z_r^p .
\tag{SegundaEntrada}
$$
Escribamos $C_t(x)=h_{n-2}(-t)-h_{n-2}(-t-x)$. Por conservación,
$$
 B(t+x)-B(t)=C_t(x)+\eta_{n-1}(-t-x)-\eta_{n-1}(-t).
$$
En $E_{t,k}$, $\eta_{n-1}(-t)\le b+B(t)\le N(0,t]+1$. Separamos el caso $N(0,t]+1>\alpha r$, de probabilidad $O(e^{-c r})$ para $C_0$ grande, independiente de $Z_r$. En el resto, si $R>r$ para un múltiplo $r\ge L$, existe $x\ge r$ con $B(t+x)-B(t)<(1+\alpha)x$. Por monotonía, con $j=\lfloor x\rfloor\ge r$,
$$
      C_t(j)+\eta_{n-1}(-t-j)<(1+\alpha)(j+1)+\alpha r
                                             \le (1+3\alpha)j
$$
tomando $L$ grande. Esto exige $C_t(j)<(1+4\alpha)j$ o $\eta_{n-1}(-t-j)<-\alpha j$. Cada uno de estos eventos es independiente de las marcas de $A$ contadas por $Z_r$. El primero usa sólo filas hasta $n-2$, el segundo sólo relojes hasta tiempo $-t-j\le -t-r$. Sus probabilidades se acotan por $Ce^{-c j}$ por (LinQ) y (ColaSalida). La unión en $j$ demuestra (SegundaEntrada).

Por el mínimo de ambas cotas cuando $r\ge C_0(t+1)$ y por la primera cuando $r<C_0(t+1)$, resulta
$$
 \mathbb E_s[Z_r^p\mathbf1_{E_{t,k}}\mathbf1_{\{R=r+L\}}]
                  \le C e^{-c_1(t+k+r)}\mathbb E_s Z_r^p
$$
para algún $c_1>0$ del compacto. Fijamos $L$ suficientemente grande para que $\log(1+L)/L<c_1/4$ y después $\delta_0\in(0,c_1/4)$. Usando (MomentoBloques) con $p=1+\delta_0$ y (BloquesAtrasados), sumamos en $r$ e integramos en $t$ la cota restante, exponencial en $t+k+r$. Así queda probado (SupervivenciaInversa).

### 6.3. Transporte de la cola y proyección de la densidad

Pongamos $p=1+\delta_0$ como en §6.2. Si $U_k=\mathbb P(W\ge k\mid\mathcal F_{n-1})$, por (PasoNivel), Jensen en el suceso $T_k<\infty$ dado el pasado anterior y (SupervivenciaInversa),
$$
     \mathbb E_s\left[\mathbf1_{\{b\le k\}}\frac{U_k^{p+1}}{P_k^p}\right]
                     \le C e^{-dk},\qquad k\ge1.
\tag{ColaSobreAtomo}
$$
Se asigna cero cuando ambos son cero. La estimación asegura que no se requiere dividir por cero un numerador positivo en el conjunto indicado.

En el bloque observado escribamos $r_b=f(b)+1\ge2$. Consideramos los pares de datos formados por el prefijo $\eta_1,\ldots,\eta_{n-1}$ y el valor $W$. A cada realización le asignamos la lista de valores de la última coordenada
$$
          W\qquad\text{y además}\qquad
           k=r_b,\ldots,W-1\quad\text{si }W>r_b .
$$
Sea $\lambda$ la medida esperada que cuenta todos los pares formados con el mismo prefijo y los valores de la lista. Respecto de la ley ordinaria de los pares, $\lambda$ tiene una densidad de norma $p+1>2$ uniformemente acotada. De hecho al retener toda $\mathcal F_{n-1}$ en vez del prefijo, la densidad es
$$
        1+\mathbf1_{\{W\ge r_b\}}
                  \frac{\mathbb P(W'>W\mid\mathcal F_{n-1},W)}{P_W},
$$
donde $W'$ usa otro reloj independiente con la misma barrera. Es la suma de la masa inicial y la recibida de todos los valores estrictamente superiores. La cota de norma se obtiene multiplicando por $P_k$ en cada átomo, usando $b\le k$ para $k\ge r_b$ y sumando (ColaSobreAtomo). Al proyectar en el prefijo, o en $\mathcal G$ y $W$, se conserva por Jensen la cota de norma de esta **densidad**, sin mezclar productos de probabilidades complementarias.

### 6.4. Llegada a un estado común

Cuando $W\le r_b$, aplicar $\Phi_{n-1}$ disminuye $W$ en $f(b)$, dejándolo a lo sumo en $1$. Si queda en $1$ se termina allí, y si queda en un valor no positivo se aplica $\Phi_n$ para obtener $1$. Al final el bloque es siempre
$$
     (\eta_1,\ldots,\eta_{n-2},\,b-f(b),\,-1).
$$
Denotemos por $g_*$ la función $g$ evaluada en ese bloque. Si $W>r_b$, primero se desciende hasta $r_b$ pagando los pasos inversos de $\Phi_n$ en $k=W-1,\ldots,r_b$. Son efectivamente pasos inversos en el bloque, pues $k\ge1$ da $T(k)=k+1$. Se llega al mismo valor $g_*$.

En consecuencia, puesto $D=|\nabla_n g|+|\nabla_{n-1} g|+|\nabla_n g|\circ\Phi_{n-1}$, se tiene $|g-g_*|\le\sum_{\rm lista}D$. En esta expresión las funciones del bloque se evalúan con $\eta_n$ igual al opuesto de cada valor listado. Para
$$
               1<c<2p/(p+1)
$$
el control de $\lambda$ de §6.3 y (CostoPalabra) implican
$$
   \mathbb E_s\sum_{\rm lista} D^c
       =\int D^c\,d\lambda
       \le C\|D\|_{c(p+1)/p}^c
       \le C\big(\|\nabla_n g\|_2+\|\nabla_{n-1} g\|_2\big)^c.
$$
La longitud de la lista es $\le 1+W^+$ y tiene momentos de todo orden. Para $1<a<c$ aplicamos Hölder en la suma y luego a la esperanza de
$(1+W^+)^{a(1-1/c)}(\sum_{\rm lista}D^c)^{a/c}$. Resulta la cota de (BordeTerminal) para $\|g-g_*\|_a$. Como $g_*$ es medible en $\mathcal G$, la contracción de la esperanza condicional concluye la prueba.

**Alcance.** En la covarianza con $\phi=f(\eta_n)$ o $\eta_n$ se puede ahora aislar con costo de dos sitios la parte que desaparece al proyectar en los gradientes terminales anteriores. Sigue pendiente la covarianza de la parte predicha por ese prefijo. La estimación de una coordenada no permite iterar gratuitamente, pues la energía de una proyección del test al prefijo no se conserva por simple Jensen.

## 7. Marcas impuestas en tiempos arbitrarios

La estimación (PalabraTerminal) admite la siguiente extensión. En un proceso iniciado en la ley estacionaria $\mu$ imponemos $m$ marcas de sitios $i_j$ en tiempos $s_j\le0$, ordenados de menor a mayor, tomando el orden escrito para los empates. Sean $I_j\subset(-\infty,0)$ intervalos abiertos de longitudes $l_j>0$ cuyos puntos están a distancia a lo sumo uno de $s_j$. Se pide que $I_j$ preceda sin solaparse a $I_k$ para $j<k$ siempre que $s_j<s_k$, y también si $s_j=s_k$ con $|i_j-i_k|\le1$. La ley terminal $\mu_{\rm imp}$ satisface
$$
 \boxed{\qquad
 \left\|\frac{d\mu_{\rm imp}}{d\mu}\right\|_q
        \le (Cq^3)^m\prod_{j=1}^m l_j^{-(1-1/q)},\quad 1\le q<\infty .\qquad}
\tag{PalabraTemporal}
$$
En particular al particionar los tiempos en ventanas $(-a-1,-a]$, $a=0,1,\ldots$, con cantidades $m_a$ de marcas impuestas, basta dar a cada marca un intervalo de largo $1/m_a$ dentro de su ventana. El producto se acota entonces por $\prod_{a:m_a>0}m_a^{m_a(1-1/q)}$. Para un grupo de marcas simultáneas dentro de una ventana se puede reservar un intervalo común y proceder dentro de él por componentes como en §5.

**Prueba.** Tomamos $u_j$ uniformes independientes en $I_j$ e interpolamos los tiempos a $s_j+hr(u_j-s_j)$ con $0\le hr\le1$. Para $hr>0$ el orden es fijo una vez elegidos los $u_j$. Sólo se permutan simultáneas con sitios no vecinos entre sí en cada inversión. En $hr=0$ se obtiene exactamente la ley solicitada. Usamos un tiempo inicial fijo anterior a todos los tiempos posibles y dejamos evolucionar antes de la primera marca impuesta.

Justificamos el resto de Taylor en $hr$ con los mismos límites de §5.2. En volumen finito, sobre pruebas, el operador para la inserción de una letra es $T_i F=F\circ\Phi_i$, y en cada hueco actúa el semigrupo del volumen. Al diferenciar en el tiempo de la letra $i$ se obtiene, en lugar de $T_i$, el conmutador $L T_i-T_i L$ del generador de ese volumen, por las derivadas de los dos huecos adyacentes. Vale también con el primer y el último hueco, y en la dirección admitida en la cara de empate. A orden $d$ en esa misma letra se obtiene el conmutador iterado, de norma en funciones acotadas a lo sumo $6^d d!$, por la misma cuenta local de §5.1, sin usar estacionariedad en volumen finito. Derivar en otra letra actúa sólo sobre la inserción de esa otra letra. Así la derivada de orden $k$ en el parámetro común, dividida por $k!$, tiene norma a lo sumo
$$
 \sum_{\sum d_j=k}\prod_{j=1}^m
       \frac{|u_j-s_j|^{d_j}6^{d_j}d_j!}{d_j!}
           \le 6^k\binom{m+k-1}{k}\le 2^m 12^k .
$$
Es una cota de operador uniforme en los huecos. Aplicamos Taylor e integramos contra la medida $\beta$ de §5.2, obteniendo (ErrorPalabra) en el volumen finito con el mismo tiempo inicial y la misma ley de arranque. Para una prueba cilíndrica acotada las esperanzas convergen al quitar el corte, pues la influencia desde su frontera requiere una cadena de Poisson hasta la región que contiene los sitios impuestos y el soporte de la prueba. En este límite se mantienen fijos $m$, los sitios y los tiempos inicial y final. La cota de variación total pasa desde las pruebas cilíndricas al conjunto de las medibles acotadas por aproximación en primera norma de la medida de variación. Así queda (ErrorPalabra) en la recta.

Para el promedio con $r$ fijo y $hr>0$, las ventanas interpoladas tienen largos $hr l_j$. Son disjuntas para marcas de un mismo sitio, aun en los empates. Se usa de nuevo Mecke como en §5.3, partiendo ya de la ley estacionaria en la recta. Los conteos tienen medias a lo sumo dos, por lo que el mismo cálculo de momentos con una constante numérica mayor vale para ellos. Interpolar y sumar las diferencias prueba (PalabraTemporal).

**Distinción.** La densidad controlada corresponde al perfil terminal, o a cualquier observación que se obtenga de él por un mismo núcleo de transición. No es una densidad respecto de la ley de los relojes o de la trayectoria entera donde se verían puntos en tiempos deterministas.

## 8. Inyección exacta de una unidad en el borde por modificación del pasado

**Resultado bajo (CU).** En la ley ordinaria $\mu_s$ a pendiente $s$, con $\mu_s^{[n]}$ su marginal de los primeros $n$ gradientes, se tienen
$$
 \boxed{\qquad
     \left\|\frac{d\,(\eta\mapsto\eta+e_n)_*\mu_s^{[n]}}
                       {d\mu_s^{[n]}}\right\|_{1+\epsilon}
               \le C_K,\qquad n\ge1,\ s\in K ,
       \qquad}
\tag{UnidadBorde}
$$
para algún $\epsilon>0$ local. Aquí $e_n$ es el vector que agrega una unidad sólo a la última coordenada. El mismo resultado vale en el semieje terminal de todos los sitios hasta $n$. Se construye una modificación de los relojes pasados con densidad en $L^{1+\epsilon}$ ya en el espacio de esos relojes. Sólo la ley terminal proyectada al semieje es la traslación afirmada. La parte hacia la derecha del sitio $n$ podría cambiar más.

### 8.1. Cadena retrospectiva de saltos

En tiempo ordinario cero fijamos $t_{n+1}=0$ y, sucesivamente para $i=n,n-1,\ldots$, tomamos $t_i$ la última marca en la fila $i$ anterior a $t_{i+1}$. Los huecos $t_{i+1}-t_i$ son exponenciales independientes de tasa uno, por independencia de filas al buscar hacia atrás. El salto real en $t_i$ es $D_i=f(\eta_i(t_i-))$. Sea
$$
           L=\inf\{\ell\ge0:D_{n-\ell}=1\}.
$$
No se supone que $L$ sea parada para la exploración de esas filas. Se tiene
$$
                    \mathbb P_s(L\ge m)\le C_K e^{-c_K m},
                       \qquad m\ge1.
\tag{CadenaUnidad}
$$
En efecto si $L\ge m$, los últimos $m$ saltos de la cadena tienen tamaño mayor que uno. Cada uno llega entonces a la altura de la fila precedente más uno, y esa altura se mantuvo desde la marca elegida en ella. Por ello
$$
                   h_n(0)-h_{n-m}(t_{n-m+1})=m .
$$
Por $v(s)\ge1+s$ y $v'(s)<1$, se tiene $v(s)-s>1$ estrictamente en el interior, con margen local uniforme. Elegimos $\alpha>0$ pequeño de modo que $(1-\alpha)v(s)-s>1$ con margen. Salvo error exponencial por Chernoff, $-t_{n-m+1}\ge(1-\alpha)m$. En ese caso la igualdad exige
$$
    -\sum_{i=n-m+1}^{n}\eta_i(0)
      +h_{n-m}(0)-h_{n-m}(-(1-\alpha)m)\le m.
$$
Esto tiene costo exponencial por [F] (EspP) a desviación lineal y [G] (LinQ), sin condicionar esos controles en los tiempos de la cadena. Así se prueba (CadenaUnidad).

### 8.2. Cómo modificar los relojes

Si $L=0$ se borra sólo la última marca de la fila $n$, que tenía salto unitario. La ley imagen de este caso, sin normalizar y sobre todos los relojes, tiene densidad acotada por la edad de la primera marca restante de esa fila, de ley exponencial bajo la referencia. En efecto se puede olvidar el requisito de salto unitario, y por Mecke la longitud admisible para reponer la última marca es esa edad.

Fijemos ahora $L=\ell\ge1$ y $j=n-\ell$. En esta construcción reservamos el símbolo $t_{j-1}$ para **la marca anterior a $t_j$ en la propia fila $j$**, dejando de prolongar la cadena hacia filas menores. Sea $H_i=h_i(t_i)$ para $j\le i\le n$. Se cumple
$$
          H_i=H_{i-1}+1\quad(j<i\le n),\qquad
          h_j(t_j-)=H_j-1,\qquad h_i(t_i-)\le H_i-2\quad(i>j).
$$
Para cada fila $k=j+1,\ldots,n$ se hacen los pasos siguientes.

1. Se borran todas sus marcas en el intervalo abierto $(t_{\max(j-1,k-3)},t_k)$.
2. Se agrega una marca $u_k$ uniforme en $(t_{k-2},t_{k-1})$, independientemente para las filas dadas las marcas originales.
3. Se conserva $t_k$ si $k<n$ y se borra $t_n$ en la última fila.

Todo lo demás queda igual. Anclamos las alturas de las dos construcciones del mismo modo antes de $t_{j-1}$. Los cambios son finitos y la evolución hasta cero usa la regla directa. Para justificar la evaluación en la versión estacionaria como función de los relojes, en §8.3 se comprueba continuidad absoluta de la transformación, y puede tomarse primero un tiempo inicial entero anterior a todos los cambios. La construcción estacionaria causal anterior a ese tiempo es la misma en las dos realizaciones.

En cada $k>j$ la nueva marca $u_k$ lleva la altura exactamente a $H_k-1$. Para $k<n$ la marca conservada $t_k$ la restaura a $H_k$ y desde entonces esa fila sigue la vieja trayectoria. En detalle, para $k=j+1$ la fila $j$ tenía valor $H_j-1$ en todo $(t_{j-1},t_j)$, y no hubo cambios en las filas hasta $j$. Para el paso inductivo, la fila $k-1$ sólo pudo aumentar respecto de su trayectoria original a partir de $u_{k-1}>t_{k-3}$, y está en $H_{k-1}-1$ durante $(t_{k-2},t_{k-1})$. Toda disminución anterior sólo pudo bajar la trayectoria de $k$ por monotonía. Por el borrado, antes de $u_k$ no hay oportunidad de recibir el aumento de la fila precedente, luego la altura antes de esa marca es $\le H_k-2$. En la marca se obtiene $H_{k-1}=H_k-1$. No hay más marcas antes de $t_k$, donde la fila precedente ya está restaurada y tiene altura $H_{k-1}$. De aquí se sigue lo afirmado para $k<n$. Al omitir la restauración en $n$ se termina en $H_n-1$, pues no había otra marca posterior en esa fila. Por lo tanto todos los gradientes anteriores quedan iguales y $\eta_n$ aumenta exactamente en uno.

### 8.3. Densidad de la modificación

Para $\ell\ge1$ y $j=n-\ell$ escribamos
$$
 S=-t_{j-1},\qquad d_k=t_{k-1}-t_{k-2},\qquad
     B_\ell=1+\ell+S+\sum_{k=j+1}^n\log^+(1/d_k).
$$
En esta definición para cada $\ell$ determinista se exploran las filas hasta $j$ y el hueco adicional de la misma fila $j$, sin condicionar en $L=\ell$. Para dicho $\ell$ los $\ell+2$ huecos que suman $S$ son exponenciales independientes. Los $d_k$ son huecos distintos de esa lista. Se tiene
$$
     \mathbb P_s(L\ge1,\ B_L>x)\le C_K e^{-c_K x}.
\tag{CostoUnidad}
$$
En efecto para cada $\ell$ fijo, $\mathbb E e^{a B_\ell}\le C^{\ell+2}$ con $a>0$ numérico pequeño, pues para una exponencial $D$ la esperanza de $e^{a D}\max(1,D^{-a})$ es finita si $0<a<1$. Para $\ell\le c x$ usamos esta estimación y unión, con $c>0$ suficientemente pequeño. Para $L>c x$ usamos (CadenaUnidad).

Para cada $\ell$ y $x\ge1$ acotamos la ley imagen sin normalizar de $\{L=\ell,\ B_\ell\le x\}$. En la integral de cualquier prueba no negativa se puede omitir $L=\ell$ y realizar la misma regla sobre los relojes sin mirar las alturas. Las épocas $t_{j-1},t_j,\ldots,t_n$ tienen densidad $e^{-S}$ en el dominio ordenado anterior a cero, respecto del producto de los diferenciales de tiempo. Fijadas esas épocas, se tienen los puntos indicados, los huecos vacíos de la búsqueda y Poisson independientes en el resto. Esto se deduce explorando filas sucesivas y dos huecos en la última explorada. Los intervalos abiertos que se vacían en §8.2 tienen longitud total a lo sumo $3S$, pues cada hueco figura a lo sumo tres veces. Junto a las ausencias ya exigidas en la búsqueda las regiones vacías tienen medida en espacio y tiempo a lo sumo $4S$.

Así, fijados los $t_i$ y los $u_k$, podemos generar la imagen tomando Poisson ordinarios, exigiendo que estén vacíos en esas regiones y agregando después los puntos siguientes,
$$
     t_{j-1},t_j\ \text{en la fila }j,\qquad
     t_i\ \text{en la fila }i\ (j<i<n),\qquad
     u_k\ \text{en la fila }k\ (j<k\le n).
$$
La exigencia de vacíos se implementa con una indicadora y un factor de normalización $\le e^{4S}$. La densidad de los $u_k$ cuesta $\prod_k d_k^{-1}$. En $B_\ell\le x$, el producto de estos factores es a lo sumo $e^{5x}$. Se integra por Mecke en todos los puntos agregados, considerando $t_n$ como un parámetro de integración ordinaria, pues se borró. De este modo el costo restante es contar en los relojes de la imagen las tuplas posibles de puntos agregados, verificando los intervalos vacíos después de quitar esos puntos. Se da la cuenta explícita porque una cota por todos los puntos en la región de largo $x$ en cada fila perdería la cola exponencial.

* La marca $t_{n-1}$ está en la fila $n-1$ en $[-x,0]$. Para cada elección de ella, $t_n$ sólo cuesta longitud a lo sumo $x$.
* Con $t_{n-1}$ dada, cada $t_i$ para $i=n-2,\ldots,j$ se recupera como la última marca de su fila antes de $t_{i+1}$. El intervalo hasta $t_{i+1}$ estaba vacío y la marca extra de su fila, si la hubo, está antes de $t_i$. Se recupera $t_{j-1}$ como la anterior a $t_j$ en su propia fila.
* Para $j<k<n$ la marca $u_k$ es la inmediatamente anterior a $t_k$ en su fila, por el borrado. Para $k=n$ es la última antes de cero.

Con $N_{n-1}$ el conteo de la fila $n-1$, queda para la ley imagen indicada una densidad acotada por
$$
                    x e^{5x} N_{n-1}[-x,0].
$$
En particular tiene segunda norma $\le C e^{C x}$ bajo los relojes de referencia. Sumando en $\ell$ con $\ell\le x$ el costo sigue siendo $\le C e^{C x}$. Esto justifica también la continuidad absoluta para realizar las comparaciones de alturas del apartado anterior.

Finalmente separamos las imágenes de $L\ge1$ según $a-1<B_L\le a$ para enteros $a\ge1$. Sus densidades tienen primera norma $\le C_K e^{-c_K a}$ por (CostoUnidad) y segunda norma $\le C e^{C a}$ por la cuenta precedente. Por interpolación sus normas $1+\epsilon$ son sumables para $\epsilon>0$ suficientemente pequeño según el compacto. Añadimos el caso $L=0$ y proyectamos por esperanza condicional para obtener (UnidadBorde).

**Alcance.** La estimación es para una inyección de signo positivo a la derecha. Por ejemplo, para cualesquiera pruebas acotadas del prefijo da
$$
           \mathbb E_s |g(\eta+e_n)|
                    \le C_K\|g\|_{(1+\epsilon)/\epsilon}.
$$
En (BordeNegativo) se requiere una covarianza con una señal cuya media dependa de la pendiente. La diferencia entre la densidad de (UnidadBorde) y uno está centrada en su ley por construcción. Aún falta transformar esta comparación en un control de tal covarianza.

## 9. Condicionar las tasas inversas en el semieje de entrada

**Resultado parcial bajo (CU).** Usamos la ley ordinaria de una pendiente $s$ y la notación $Z_i=r_i-1$ y $C_i$ de [objetivo.md](objetivo.md) §43. Las proyecciones $\Pi_n$ de esta sección son sobre $\mathcal H_n=\sigma(\eta_i:i\le n)$ en el instante terminal. Definimos para $j\le n$
$$
   M_{j,n}=\Pi_n\sum_{i=j}^n Z_i,\qquad
   V_{j,n}=M_{j,n}-M_{j,n-1}
$$
y $M_{j,k}=0$ si $k<j$. Para $j$ fijo los $M_{j,n}$ forman una martingala creciente en información. En efecto $\Pi_{i-1}Z_i=0$, ya que $\Phi_i$ no afecta el semieje anterior.

Para una sucesión real de soporte finito $(a_j)_{j\le n}$ se tienen, para algún $b>1$ local,
$$
 \boxed{\begin{aligned}
    \sum_{i\le n}\mathbb E_s
           \left|\nabla_i \sum_{j\le n} a_j M_{j,n}\right|^2
                    &\le C\sum_{j\le n} a_j^2,\\
    \left\|\sum_{j\le n} a_j V_{j,n}\right\|_b
                    &\le C_K\left(\sum_{j\le n} a_j^2\right)^{1/2}.
 \end{aligned}}
\tag{InnovacionesInversas}
$$
La primera desigualdad no requiere (CU). Por dualidad, para $b'=b/(b-1)$,
$$
         \sum_{j\le n}|\mathbb E_s[\phi V_{j,n}]|^2
                        \le C_K\|\phi\|_{b'}^2 .
\tag{BesselInversa}
$$
En particular para $\phi=\eta_n$ o $f(\eta_n)$ las respuestas $\mathbb E_s[\phi M_{j,n-1}]$ son de cuadrado sumable en $j<n$. Se puede interpretar esta última expresión como una integración por partes para la predicción desde el semieje anterior, puesto que
$$
  \mathbb E_s[\phi M_{j,n-1}]
     =\sum_{i=j}^{n-1}\mathbb E_s[\nabla_i \Pi_{n-1}\phi].
\tag{PrediccionInversa}
$$
En efecto $M_{j,n}$ es ortogonal a todas las pruebas del bloque $j+1,\ldots,n$ por estacionariedad. Para tales pruebas la suma de los generadores desde $j$ a $n$ ya es el generador completo. Se concluye por (BesselInversa), usando la aproximación por truncaciones para pruebas no acotadas y los momentos de (PalabraTerminal).

### 9.1. Prueba

El semigrupo directo preserva las funciones de $\mathcal H_n$ por unilateralidad y su restricción tiene adjunto $P_{t,n}^*$ tal que $P_{t,n}^*\Pi_n=\Pi_n P_t^*$. Es una identidad en segunda norma, ensayando contra todas las funciones de ese semieje. Por (EcuacionInversa) y diferenciación en segunda norma,
$$
              \mathcal L_n^* M_{j,n}=-\Pi_n C_{j-1},
$$
pues intercambiar el orden de las marcas $n,n+1$ no altera el resultado en los sitios hasta $n$ y así $\Pi_n C_n=0$. En particular $F=\sum_{j\le n} a_j M_{j,n}$ está en el dominio del adjunto en el semieje y tiene todos los momentos por (PalabraTerminal). Por (OrdenDosMarcas) y Cauchy–Schwarz,
$$
     |\langle \mathcal L_n^* F,g\rangle|
                 \le C\|a\|_{\ell^2}
                            \left(\sum_{i\le n}\mathbb E_s|\nabla_i g|^2\right)^{1/2}
$$
para $g$ de ese semieje con todos los momentos. Se aplica (EnergiaInversa) a $F$ en el semieje, obteniendo la primera cota de (InnovacionesInversas). En detalle, en la prueba de [objetivo.md](objetivo.md) §43.2 se retiene cualquier conjunto finito de sitios hasta $n$. Las marginales de los dos extremos aún tienen las dominaciones necesarias al proyectar. El límite del incremento cuadrático completo dividido por el tiempo es $-2\langle\mathcal L_n^*F,F\rangle$ por el dominio recién verificado. No se exige que la extensión de $F$ al perfil completo esté en el dominio del adjunto allí.

La prueba de (BordeTerminal) pasa a funciones de todo $\mathcal H_n$ con todos los momentos, tomando $\mathcal G=\mathcal H_{n-1}$. Se usan listas de valores con el mismo prefijo infinito, observando que la cota para su densidad ya fue probada con $\mathcal F_{n-1}$ completa y luego proyectada. Los cambios por palabras mantienen la continuidad absoluta en el semieje y el argumento con el estado común de §6.4 usa sólo los dos sitios finales. Alternativamente se truncan los **valores** de la prueba y se usa la contracción de los saltos por truncación. De aquí y de $F-\Pi_{n-1}F=\sum_{j\le n}a_j V_{j,n}$ sale la segunda cota. La dualidad para las sucesiones de soporte finito prueba (BesselInversa).

### 9.2. Observaciones de dimensión finita

Si $\mathcal B$ está generada por $k$ gradientes terminales fijos, para cualquier ubicación de esos sitios,
$$
            \sum_{j\le n}\|\mathbb E_s[V_{j,n}\mid\mathcal B]\|_1^2
                            \le C_{K,k}.
\tag{BloqueInnovacion}
$$
En efecto si $B$ recorre los átomos de $\mathcal B$, por (BesselInversa) aplicado a $\mathbf1_B$ y la desigualdad triangular en $\ell^2$, la raíz del miembro izquierdo es a lo sumo $C_K\sum_B\mathbb P_s(B)^{1/b'}$. La suma es finita uniformemente para $k$ fijo. Los átomos donde la mayor magnitud de los $k$ gradientes es $l$ son a lo sumo $(2l+1)^k$ y cada uno tiene masa a lo sumo $C_K e^{-c_K l}$ por la cola de un gradiente.

En particular cuando $\mathcal B$ está en los sitios $j+1,\ldots,n$ la proyección de $M_{j,n-1}$ sobre $\mathcal B$ es la opuesta de la de $V_{j,n}$. Esto controla la parte vista desde un bloque fijo de la tasa acumulada anterior. En cambio (BesselInversa) no implica $\sum_{j\le n}\|V_{j,n}\|_2^2<\infty$ uniformemente, pues las pruebas deben mantenerse iguales en todos los términos de la suma. Por traslación y ortogonalidad de martingalas, la suma de esas segundas normas al cuadrado restringida a $j=n-m+1,\ldots,n$ es $\|M_{n-m+1,n}\|_2^2$, para la que (BloqueInverso) de [objetivo.md](objetivo.md) da $O(\log(2+m))$. Tampoco se ha acotado la covarianza de $f(\eta_n)$ contra cualquier test del semieje con energía pequeña.

### 9.3. Mejora a segunda norma con pesos de intervalo

Para todos $a\ge0$, $m\ge1$ enteros,
$$
         \left\|\sum_{k=a}^{a+m-1} V_{-k,0}\right\|_2\le C\sqrt m .
\tag{IntervaloInnovacion}
$$
Esto extiende la segunda cota de (InnovacionesInversas) a $b=2$ para intervalos y, por partes, para pesos de variación total acotada en un intervalo de largo $m$. No requiere (CU).

Escribamos $D_i=\Pi_i-\Pi_{i-1}$ y $A_k=D_0 Z_{-k}$ para $k\ge0$. Como $D_i Z_j=0$ para $i<j$ y $\Pi_n Z_j\to Z_j$ en segunda norma al aumentar $n$, por traslación y ortogonalidad
$$
   \sum_{k\ge0}\|A_k\|_2^2=\|Z_0\|_2^2,\qquad
   \left\|\sum_j w_j Z_j\right\|_2^2
           =\sum_i\left\|\sum_{j\le i} w_j A_{i-j}\right\|_2^2.
$$
Estas fórmulas valen también para pesos complejos finitos. Sea $A(\theta)=\sum_{k\ge0}A_k e^{ik\theta}$ en segunda norma para el producto de la medida $d\theta/(2\pi)$ en $[-\pi,\pi]$ y la ley estacionaria. Por Parseval,
$$
    \int_{-\pi}^{\pi}\left|\sum_j w_j e^{ij\theta}\right|^2
                 \|A(\theta)\|_2^2 \frac{d\theta}{2\pi}
                   \le C\|w\|_{\ell^2}\|\partial w\|_{\ell^2}
$$
por (MarcasInversas), separando partes real e imaginaria. Tomando $w_j=N^{-1/2} e^{-ijx}\mathbf1_{\{1\le j\le N\}}$ y dejando crecer $N$ se deduce
$$
                 \|A(x)\|_2^2\le C|1-e^{ix}|\quad\text{casi en todo }x .
$$
En efecto a la izquierda se convoluciona con el núcleo de Fejér de masa uno, que tiende a la identidad en primera norma por continuidad de las traslaciones, ya que su masa fuera de todo entorno de cero tiende a cero. Se puede pasar a una subsucesión con convergencia casi segura. A la derecha la norma de las diferencias tiende a $|1-e^{ix}|$.

Por lo tanto $A(\theta)/(1-e^{i\theta})$ es integrable en norma $L^2(\mu)$, acotada por $C|\theta|^{-1/2}$. Su coeficiente de orden $k\ge0$ es $\sum_{d=0}^k A_d=V_{-k,0}$, pues puede aproximarse el denominador por $1-r e^{i\theta}$ para $r\uparrow1$ y usar convergencia dominada ya que $|1-r e^{i\theta}|\ge\sqrt r |1-e^{i\theta}|$. La suma de $m$ coeficientes consecutivos tiene norma a lo sumo
$$
     C\int_{-\pi}^\pi |\theta|^{-1/2}\min(m,\pi/|\theta|)\,d\theta
                  \le C'\sqrt m ,
$$
como se quería.

## 10. Reemplazar las últimas filas del semieje a costo de densidad

**Resultado bajo (CU).** Existe una prueba más directa de (UnidadBorde) que permite elegir todos los gradientes de un sufijo fijo. Para $k\ge1$ sea $\mathcal H_{n-k}$ la información terminal hasta $n-k$ y $X=(\eta_{n-k+1},\ldots,\eta_n)$. Para $x\in\mathbb Z^k$ sea
$$
              p_x=\mathbb P_s\{X=x\mid\mathcal H_{n-k}\}.
$$
Existen $a,c,C>0$ según $K$ y $k$ tales que
$$
                  \boxed{\qquad \mathbb E_s[p_x^{-a}]
                             \le C e^{c\|x\|_\infty} .\qquad}
\tag{AtomoSufijo}
$$
En particular cada átomo es positivo casi seguramente y el mismo control vale al sustituir $\mathcal H_{n-k}$ por cualquier subinformación, por convexidad. Las constantes no se controlan uniformemente al crecer $k$.

### 10.1. Forzar un único valor y luego varios

Usamos alturas sin reanclar en una ventana. Para alcanzar un nivel entero $H$ en una fila dada, partiendo en $-2S$ de altura entre $H-CS$ y $H$ y con la altura de la fila precedente en $-S$ a lo sumo $H-1$, hay probabilidad $\ge e^{-C_1 S}$ de terminar exactamente en $H$ al tiempo cero. Aquí $S$ es un entero positivo determinista y $C$ un entero fijo. En efecto, hasta alcanzar el nivel en $[-2S,-S]$ se admite cualquier marca del reloj. Cada marca aumenta al menos uno y el nivel no puede sobrepasarse en ese tramo sin haberlo alcanzado. La probabilidad de disponer de al menos $CS$ puntos de Poisson en el tramo es $\ge e^{-C_2 S}$, usando sólo el término $CS$ en la masa de Poisson. Tras el primer arribo al nivel, incluso si es al inicio, se pide silencio hasta cero, con probabilidad condicional $\ge e^{-2S}$. El arribo es parada con la entrada prefijada. No se condiciona en el número total de puntos al pedir el silencio.

Para el sufijo de $k$ filas sea $i_0=n-k$, $i_j=i_0+j$, $S_j=2^{j-1}S$ y $H_j=h_{i_0}(0)-\sum_{l=1}^j x_l$. Fijamos la información $\mathcal A$ de los relojes de las filas hasta $i_0$ hasta cero y de cada fila $i_j$ sólo hasta su tiempo $-2S_j$. El evento
$$
 E_S=\bigcap_{j=1}^k
   \{H_j-C S_j\le h_{i_j}(-2S_j)\le H_j,\quad
                        h_{i_{j-1}}(-S_j)\le H_j-1\}
$$
es medible con esos datos al tomar como ancla $h_{i_0}(0)$. En efecto $-S_j=-2S_{j-1}$ para $j\ge2$ y las alturas previas se reconstruyen por unilateralidad. Dada $\mathcal A$, los relojes restantes en las ventanas propias siguen siendo independientes. En $E_S$ aplicamos la construcción de una fila. En la etapa de ascenso de cada una la entrada hasta $-S_j$ está fijada. Después del ascenso no se usa la entrada, pues se pide silencio. Por ello
$$
          \mathbb P_s(X=x\mid\mathcal A)\ge
                         \mathbf1_{E_S} e^{-C_k S}.
$$

Para $C$ suficientemente grande según el compacto, y $S\ge C'_k(1+\|x\|_\infty)$, la probabilidad de $E_S^c$ es $\le C_k e^{-c_k S}$. Para cada altura se compara con $h_{i_0}(0)$ por los a lo sumo $k$ gradientes a tiempo cero y la corriente de su propia fila en la duración indicada. La suma de los gradientes tiene cola exponencial por $k$ fijo y (ColaSalida). Por (LinQ) cada corriente difiere de $v(s)$ por su duración en a lo sumo una fracción pequeña de esa duración salvo costo exponencial. Esto da las desigualdades de $E_S$ usando $v(s)>1$ y la cota superior local de $v$. Los estimados se aplican para cada $S$ determinista.

Al proyectar en $\mathcal H_{i_0}$ y usar Markov sobre $\mathbb P_s(E_S^c\mid\mathcal H_{i_0})$ se obtiene
$$
   \mathbb P_s(p_x<e^{-C_k S}/2)\le 2 C_k e^{-c_k S},
               \qquad S\ge C'_k(1+\|x\|_\infty).
$$
Sumar en los enteros $S$ para un momento $a>0$ suficientemente pequeño da (AtomoSufijo).

### 10.2. Consecuencia para leyes modificadas

Sea $\widehat X$ un vector entero de dimensión $k$, definido en el mismo espacio o en una extensión, tal que $\mathbb P_s(\|\widehat X\|_\infty>u)\le C e^{-c u}$ uniformemente. Reemplazar $X$ por $\widehat X$ manteniendo **todo** el semieje hasta $i_0$ produce una ley en $\mathcal H_n$ de densidad acotada en $L^{1+\epsilon}$ respecto de la original, para algún $\epsilon>0$ según las constantes y $k,K$. En efecto si $\widehat p_x=\mathbb P_s(\widehat X=x\mid\mathcal H_{i_0})$, el momento de orden $1+\epsilon$ de la densidad es
$$
     \sum_x \mathbb E_s[\widehat p_x^{1+\epsilon}p_x^{-\epsilon}]
     \le\sum_x \mathbb P_s(\widehat X=x)^{1/2}
                          (\mathbb E_s p_x^{-a})^{\epsilon/a}
$$
para $2\epsilon\le a$, por Cauchy–Schwarz e interpolación. El miembro derecho converge al elegir $\epsilon$ suficientemente pequeño en (AtomoSufijo). Esto incluye toda modificación acotada de un bloque terminal de largo fijo, en particular los dos sentidos de una inyección unitaria. El argumento da densidad en el perfil observado, mientras §8 identifica directamente una modificación de los relojes para una inyección positiva.

## 11. Predicción del semieje izquierdo ante un cambio del sufijo

**Resultado bajo (CU).** Supongamos disponible en el compacto, con margen, una potencia de presión $2<p\le3$ y pongamos $\zeta=(p-1)/(2p)$. Sirve en particular la potencia previa de [G] (Pol). En la ley ordinaria escribamos $U=\eta_{\le0}$, $B=\eta_{1:n-k}$, $X=\eta_{n-k+1:n}$ para $k$ fijo y $n\ge2k$. Denotamos por $K(b,x,\cdot)$ la ley de $U$ dados $B=b$, $X=x$. Para $\widehat X$ como en §10.2 se cumple
$$
    \boxed{\qquad
     \mathbb E_s\|K(B,X,\cdot)-K(B,\widehat X,\cdot)\|_{\rm TV}^2
                                   \le C_{K,k} n^{-d}
           \qquad}
\tag{ExteriorSufijo}
$$
para algún $d>0$ que puede depender de $K,k$ y de las constantes de cola de $\widehat X$. La variación total en esta sección se normaliza como el supremo de diferencias en sucesos. Sirve, en particular, al sumar o restar una unidad en el último sitio. Se modifica así el total de la palabra, sin pedir que la transformación sea una actualización de OSBD.

### 11.1. Información de un sitio y el exterior

Se tiene
$$
   I_s(U;\eta_{1:n})\le C n^{1-\zeta}\log(2+n),\qquad
   I_s(U;X\mid B)\le C_k n^{-\zeta}\log(2+n).
\tag{InformacionSufijo}
$$
En efecto para cada $j\ge1$ se puede construir una copia $\widetilde\eta_j$ de $\eta_j$ tal que la colección completa de esas copias sea independiente de $U$ y $\mathbb E_s|\eta_j-\widetilde\eta_j|\le C j^{-\zeta}$. No se pide que entre ellas tengan la ley conjunta de los gradientes. Para cada $j$ se arranca en tiempo $-j/4$ de un equilibrio independiente y se usan los relojes verdaderos de las filas positivas y relojes independientes en las otras. Todos los datos adicionales pueden escogerse independientes de los originales. La independencia conjunta respecto de $U$ resulta de la unilateralidad en §1. Para el error se aplica primero [G] (DisM) con todos los relojes comunes, promediando por traslación, y luego se sustituyen en la copia los de filas no positivas. El último cambio requiere una cadena de $j-1$ avances en tiempo $j/4$ y cuesta exponencialmente poco en primera norma por los segundos momentos. Es exactamente la construcción y el control de [prediccion_fila.md](prediccion_fila.md) §3 antes de pasar a la actividad.

Revelando las copias y las diferencias para identificar la palabra verdadera, por regla de la cadena y subaditividad de la entropía,
$$
        I_s(U;\eta_{1:n})
               \le \sum_{j=1}^n \operatorname{Ent}_s(\eta_j-\widetilde\eta_j).
$$
Para una variable entera $D$ con $\mathbb E|D|\le h$, $h>0$, su entropía es a lo sumo $\log(1+2h)+h\log(1+1/h)$, comparando con la ley proporcional a $(h/(1+h))^{|d|}$. La suma da la primera cota. Los incrementos sucesivos de la información son no crecientes, ya que
$$
 I_s(U;\eta_j\mid\eta_{1:j-1})
   =\operatorname{Ent}_s(\eta_0\mid\eta_{1-j:-1})
         -\operatorname{Ent}_s(\eta_0\mid\eta_{i},\ i\le-1).
$$
Así se obtiene la segunda cota sumando sobre los últimos $k$ sitios. La misma prueba vale en una mezcla finita añadiendo la entropía de la etiqueta al primer mayorante y usando la pendiente seleccionada al construir las copias condicionales.

### 11.2. Densidad de la transformación y predicción

La ley de $U$ dado $B$ se denota por $K_0(B,\cdot)$. Por Pinsker en las leyes condicionales, como en [objetivo.md](objetivo.md) §44.5, la segunda media de $\|K(B,X,\cdot)-K_0(B,\cdot)\|_{\rm TV}$ se acota por $I_s(U;X\mid B)/2$. La misma segunda media con $\widehat X$ se acota por $C I_s(U;X\mid B)^{\epsilon/(1+\epsilon)}$ por Hölder, §10.2 y que la distancia es a lo sumo uno. Con la desigualdad triangular se prueba (ExteriorSufijo).

Sea ahora $\widehat X$ una función de $(B,X)$, o el resultado de una transición aleatoria que sólo usa esos datos. Denotemos por $R$ la densidad en $\mathcal H_n$ de la ley modificada, y por $R_{[1,n]}$ su proyección en $\eta_{1:n}$. Entonces
$$
            \|R-R_{[1,n]}\|_{1+\epsilon/2}\le C_{K,k} n^{-d'}
\tag{TasaSufijo}
$$
para algún $d'>0$. En efecto $R$ pondera la ley de referencia para dar la ley de $(U,B,\widehat X)$, y $R_{[1,n]}$ para dar la misma ley de $(B,\widehat X)$ con $U$ sorteado de nuevo desde $K(B,\widehat X,\cdot)$. La primera norma de la diferencia es por lo tanto a lo sumo dos veces la primera media de la distancia de (ExteriorSufijo), pues dado $(B,X,\widehat X)$ la ley anterior de $U$ es $K(B,X,\cdot)$. Se interpola con la norma $1+\epsilon$ acotada de ambas densidades. Esto vale también para una modificación determinista de un sufijo finito que conserva el total.

### 11.3. Entropía relativa con constantes independientes del tamaño de la modificación

Consideremos una transición del sufijo como en §11.2 cuya densidad $R$ en el semieje tenga norma $q>1$ finita. Escribamos $I=I_s(U;X\mid B)$ y $\alpha=1-1/q$. Se tiene la desigualdad general
$$
 \boxed{\displaystyle
    \mathbb E_s\operatorname{KL}\big(K(B,X,\cdot)
                  \Vert K(B,\widehat X,\cdot)\big)
         \le I+C_q\|R\|_q I^\alpha\qquad(I\le1).}
\tag{EntropiaSufijo}
$$
Las constantes son independientes de los datos $U,B,X$ y de la longitud del sufijo. Para las perturbaciones de §10.2 sirven $q=1+\epsilon$ y algún $\alpha>0$. Para una marca dentro del sufijo, incluso si corresponde al sitio final $n$, se usa (PalabraTerminal) y se puede tomar cualquier $\alpha<1$ positivo. No se usa una desigualdad triangular para la entropía relativa.

Escribamos $P$ para la ley de $(U,B,X)$, $Q=P_B P_{U\mid B}P_{X\mid B}$ para el producto condicional y $T$ para la transición. Se cumple $TP=RP$, $TQ=R_{[1,n]} Q$. En efecto en $Q$ la ley de $(B,X)$ es la de $P$ y durante el cambio se conserva la independencia condicional de $U$ respecto del último dato dado $B$. Por tanto $R_{[1,n]}$ tiene norma $q$ a lo sumo $\|R\|_q$ tanto en $P$ como en $Q$.

Pongamos $L=\log(dP/dQ)$, permitiendo el valor $-\infty$ donde la densidad sea cero. Como $X$ es discreto, se tiene $P\ll Q$ y $e^L$ coincide con el cociente de las probabilidades del valor de $X$ dados $(U,B)$ y dado sólo $B$, respectivamente. También es la densidad de $K(B,X,\cdot)$ respecto de $K_0(B,\cdot)$ en la variable $U$. Usamos
$$
   \int\min(L^2,1)\,d(P+Q)
           \le C\int(\sqrt{dP}-\sqrt{dQ})^2
           \le C I ,
$$
donde la primera desigualdad es escalar, comparando $x=e^L$ con uno, y la segunda sigue de $x\log x-x+1\ge(\sqrt x-1)^2$. La misma cota para la distancia de Hellinger entre $TP$ y $TQ$ se obtiene por contracción de la entropía relativa, o añadiendo el mismo núcleo y proyectando.

En $D=\{|L|\le1\}$, por Hölder,
$$
       \int_D L^2\,d(TP+TQ)\le C\|R\|_q I^\alpha .
$$
Por Cauchy–Schwarz al factorizar la diferencia de densidades en suma y diferencia de raíces,
$$
        \left|\int_D L\,d(TP-TQ)\right|
                              \le C\|R\|_q^{1/2} I^{(1+\alpha)/2}.
$$
Asimismo,
$$
    -\int_D L\,d(TQ)
      \le \int_D (1-e^L)\,d(TQ)+ C\int_D L^2\,d(TQ)
      \le C\|R\|_q I^\alpha.
$$
En efecto $e^L$ tiene esperanza uno bajo $Q$ condicionalmente en $(B,X)$, pues $P,Q$ tienen esa misma marginal. Entonces la primera integral de la cota es la opuesta de la que se toma sobre $D^c$, de módulo a lo sumo $\int_{D^c} R_{[1,n]}\,d(P+Q)\le C\|R\|_q I^\alpha$. Para el aporte de $D^c$ bajo $TP$ sólo hace falta controlar la parte negativa de $L$. Por Hölder con $q'=q/(q-1)$,
$$
   \int_{\{L<-1\}} |L|\,d(TP)
       \le\|R\|_q
             \left(\int_{\{L<-1\}} |L|^{q'}e^L\,dQ\right)^{1/q'}
       \le C_q\|R\|_q I^\alpha,
$$
ya que $|l|^{q'}e^l$ es acotada para $l<-1$, incluyendo su límite cero.

Finalmente, en (EntropiaSufijo) el miembro izquierdo es
$$
                       I-\int L\,d(TP).
$$
Es la diferencia de los logaritmos de las densidades condicionales de $U$ respecto de su ley dada sólo $B$, antes y después de cambiar el sufijo pero con $U$ sorteado de la ley anterior. Para precisar la integrabilidad, en la ley conjunta de la terna y su modificación, la parte positiva de $L$ después del cambio se acota por la parte positiva de $L$ antes del cambio más la parte negativa del logaritmo del cociente de las dos densidades condicionales. La primera es integrable por $I<\infty$, la segunda tiene esperanza a lo sumo $1/e$ por $-x\log x\le1/e$ sobre $[0,1]$. La parte negativa después del cambio ya fue acotada. La fórmula y las tres estimaciones precedentes prueban (EntropiaSufijo).

Tomemos $k=d+2$ con $d\ge0$ y modifiquemos mediante la marca $n-1-d$, de modo que $l=n-k$ sitios la preceden. Por (AmpliarExterior) y su límite al semieje de [objetivo.md](objetivo.md) §44, (InformacionSufijo) y (EntropiaSufijo) implican, para todo $0<\alpha<1$,
$$
      0\le b(l,d)-b(\infty,d)
      \le C_{K,\alpha}\,
       \min\big(1,(d+2)(1+l)^{-\zeta}\log(2+l)\big)^\alpha .
\tag{AmpliacionFija}
$$
En efecto cada uno de los $k$ incrementos de información es a lo sumo $C(1+l)^{-\zeta}\log(2+l)$ por monotonía. Si esta cota sumada no permite aplicar (EntropiaSufijo), se usa la cota uniforme de [objetivo.md](objetivo.md) §44 para $b$. Así se controla cuantitativamente la pérdida al dejar sin observar el semieje izquierdo, incluso para una marca junto al otro borde. La ganancia se conserva si la distancia a ese borde crece como una potencia menor que $\zeta$ del largo del prefijo. Para la modificación $\eta_n\mapsto\eta_n\pm1$, (EntropiaSufijo) da una potencia positiva posiblemente menor. Estas estimaciones conciernen a la predicción del exterior izquierdo tras modificar el extremo opuesto. No son aún una estimación para la covarianza de ese extremo con una prueba de todo el interior.

## 12. Respuesta puntual del predictor inverso

**Resultado sin (CU).** Bajo las hipótesis de [objetivo.md](objetivo.md) §44, para $1\le a<2$ se tiene
$$
      \boxed{\qquad \|V_{j,n}\|_a\le C_a(1+n-j)^{-1/4},
                                \qquad j\le n .\qquad}
\tag{PuntualInversa}
$$
En particular, para $1<a<2$ y $1\le m\le (n-j)/2$,
$$
     \|M_{j,n}-M_{j,n-m}\|_a
                      \le C_a\,m^{1/a}(1+n-j)^{-1/4} .
\tag{RecorteInverso}
$$
Así la parte revelada en la última ventana de longitud $\lfloor(n-j)^\kappa\rfloor$ es de primera norma $O_\kappa((1+n-j)^{-c_\kappa})$ para cada $\kappa<1/2$ positivo y algún $c_\kappa>0$.

En efecto escribamos $V_k=V_{-k,0}$ para $k\ge0$. Por traslación, $\|V_k-V_{k-1}\|_a=\|\Pi_k r_0-\Pi_{k-1}r_0\|_a$ para $k\ge1$. De (PesoTasa) y la cota para $r_0$ sale
$$
       \sum_{k\ge1}k\|V_k-V_{k-1}\|_a^2\le C_a .
$$
Para $k\ge1$ se promedian $V_k,\ldots,V_{k+h-1}$. Por (IntervaloInnovacion) la segunda norma del promedio es $\le C/\sqrt h$. La distancia a $V_k$ en norma $a$ es a lo sumo $C_a\sqrt{h/k}$ por la desigualdad triangular y Cauchy–Schwarz en las diferencias sucesivas. Tomando $h=\lceil\sqrt k\rceil$ se prueba (PuntualInversa). El caso $k=0$ se cubre por la cota de $r_0$.

Para (RecorteInverso), las $V_{j,i}$ con $n-m<i\le n$ son diferencias de martingala en el índice $i$. Su suma tiene momento $a$ a lo sumo $C_a\sum_i\|V_{j,i}\|_a^a$, por aplicación sucesiva de
$$
       |x+y|^a\le |x|^a
          +a\operatorname{sgn}(x)|x|^{a-1} y+C_a |y|^a.
$$
Esta desigualdad se sigue de la continuidad Hölder de orden $a-1$ de la derivada de $|x|^a$. Se concluye con (PuntualInversa). Para $\kappa<1/2$ basta elegir $a>4\kappa$ en el rango indicado.

Si $\phi$ es una prueba acotada de los últimos $m$ gradientes, entonces $\mathbb E_\mu[M_{j,n}\phi]=0$ y
$$
    \left|\sum_{i=j}^{n-m}\mathbb E_\mu
                     [\nabla_i \Pi_{n-m}\phi]\right|
     =|\mathbb E_\mu[(M_{j,n-m}-M_{j,n})\phi]|
     \le C_a\|\phi\|_\infty m^{1/a}(1+n-j)^{-1/4}.
$$
Esto concierne a un cambio de tiempo simultáneo de las filas desde $j$ hasta el borde del predictor, y no a sumar una unidad de masa en una sola de ellas.

## 13. Forzar simultáneamente un sufijo de largo variable

**Refinamiento de §10.** En (AtomoSufijo) se puede tomar un exponente $a/k$ con $a$ fijo del compacto si se mide el costo en términos de las sumas de la palabra. Más precisamente sea
$$
        D(x)=\max_{1\le j\le k}\left|\sum_{i=1}^j x_i\right|.
$$
Existen $a,c,C>0$ locales independientes de $k$ con
$$
         \boxed{\qquad \mathbb E_s p_x^{-a/k}
                         \le C\exp\{C(k+D(x))\} .\qquad}
\tag{SufijoVariable}
$$
El método usa una única ventana de tiempo y pone techos escalonados en altura para todos los sitios a la vez.

### 13.1. Construcción de los techos

Como en §10 sean $i_j=n-k+j$, $0\le j\le k$. Anclamos en $h_{i_0}(0)=0$ y ponemos $H_j=-\sum_{l=1}^j x_l$ para $1\le j\le k$. Tomamos un entero
$$
                  S\ge C_0(k+D(x))
$$
con $C_0$ fijo suficientemente grande. Fijamos ahora $\mathcal A$ formada por las filas hasta $i_0$ hasta tiempo cero y las $k$ siguientes hasta $-2S$. Hay constantes $C_1,c_1>0$ tales que el evento
$$
    E_S=\left\{-C_1S\le h_{i_j}(-2S)\le -S,\ 1\le j\le k,\quad
                                      h_{i_0}(-S)\le-S/2\right\}
$$
es $\mathcal A$-medible y su complemento tiene probabilidad $\le C_1e^{-c_1 S}$. En efecto por [F] (EspP) a parámetro fijo pequeño, para $\epsilon>0$ fijo se tiene
$$
         \mathbb P_s\left(\max_{1\le j\le k}|h_{i_j}(0)|>\epsilon S\right)
                 \le C k e^{-c_\epsilon S}
$$
eligiendo $C_0$ grande para el paso de las medias, y para el costo de los momentos exponenciales en longitudes $\le k$. Se usan [G] (LinQ) en las $k+1$ corrientes, $v(s)>1$ y la cota superior local de $v$. Basta $\epsilon=1/4$ y se absorbe el factor $k+1$ disminuyendo el exponente.

Ordenemos los valores distintos de $H_j-j$ en orden creciente $M_1<\cdots<M_b$ y sea $M_0=-\lceil C_1 S\rceil-k$. Aumentamos $C_1$ si hace falta. Se cumple $M_1\ge -S/4$ y $M_b-M_0\le C_2 S$ con $C_2$ fijo. Dividimos $[-2S,-S]$ en $b$ etapas consecutivas de longitudes
$$
         t_l=S\frac{M_l-M_{l-1}}{M_b-M_0},\qquad 1\le l\le b.
$$
En la etapa $l$ el objetivo de cada fila $i_j$ es $\min(H_j,M_l+j)$. Si ya completó su objetivo terminal se le pide silencio. En caso contrario se la detiene al alcanzar $M_l+j$ y se pide silencio por el resto de la etapa. La regla se aplica a todas las filas con relojes propios.

Justifiquemos el costo en $E_S$. En la primera etapa todas parten por debajo del objetivo y a distancia a lo sumo $M_1-M_0$ de él. En las siguientes toda fila activa parte del objetivo anterior a distancia $M_l-M_{l-1}$ del nuevo. La entrada de la primera fila está por debajo de $M_l+1$ durante toda la construcción. Suponiendo que la fila precedente haya respetado el protocolo de la etapa, la entrada a la fila activa $i_j$ se mantiene a lo sumo en $M_l+j-1$. No puede haber sobrepaso antes de alcanzar el objetivo de la etapa.

Condicionando en la historia hasta el inicio de la etapa, revelamos los relojes de la etapa en orden creciente de filas. Dada la entrada, el primer arribo al techo es parada del reloj propio. Para que ocurra durante la etapa basta con disponer de $d_l=M_l-M_{l-1}$ marcas en duración $t_l\ge d_l/C_2$, con probabilidad al menos $e^{-C_3 d_l}$ por el término exacto de Poisson a duración $d_l/C_2$. Al llegar, la probabilidad de silencio durante lo restante es al menos $e^{-t_l}$. Por tanto la probabilidad de éxito en todas las etapas y todas las filas es al menos
$$
             \exp\{-k C_3(M_b-M_0)-k S\}\ge e^{-C_4 k S}.
$$
La exigencia adicional de silencio desde $-S$ hasta cero cuesta $e^{-k S}$. Al terminar, las alturas son exactamente $H_1,\ldots,H_k$, de modo que $\mathbb P_s(X=x\mid\mathcal A)\ge\mathbf1_{E_S}e^{-C_5 k S}$. En consecuencia
$$
         \mathbb P_s(p_x<e^{-C_5 k S}/2)\le 2C_1 e^{-c_1 S},
                  \qquad S\ge C_0(k+D(x)).
\tag{ProbabilidadSufijo}
$$
Se suma en $S$ como en §10.1 con $0<a<c_1/(2C_5)$ para obtener (SufijoVariable).

### 13.2. Simultaneidad y modificación de la palabra

El evento $E_S$ anterior **no depende de la palabra objetivo**. Por lo tanto en (ProbabilidadSufijo) se admite simultáneamente el mínimo de $p_x$ sobre $k+D(x)\le S/C_0$, ya que todos ellos se acotan inferiormente por $e^{-C_5 k S}\mathbb P_s(E_S\mid\mathcal H_{i_0})$. No se paga la cantidad de palabras en esta conclusión.

Consideremos modificaciones con
$$
             \mathbb P_s(D(\widehat X)>C_6 k+y)\le C_6 e^{-c_6 y},
                                             \qquad y\ge0,
$$
con constantes fijas. En particular sirven los desplazamientos deterministas de las $k$ coordenadas por enteros uniformemente acotados, por la misma cota de (EspP) usada en §13.1. Si $R$ es la densidad de la ley modificada respecto de la ley ordinaria en el semieje,
$$
                   \mathbb E_s R^{1+a'/k}\le C e^{C k}
\tag{DensidadVariable}
$$
con $a'>0$ fijo. En efecto el momento es a lo sumo $\mathbb E_s[p_{\widehat X}^{-a'/k}]$, por la fórmula de §10.2 y $\widehat p_x\le1$. Para $S\ge C_7 k$ grande, la cota simultánea y la cola de $D(\widehat X)$ dan $\mathbb P_s(p_{\widehat X}<e^{-C_5 k S}/2)\le C e^{-c S}$. Sumando sale (DensidadVariable).

Para ilustrar el alcance, si $k\le c_8\sqrt{\log n}$ con $c_8$ suficientemente pequeño y la modificación es función de la palabra, la entropía relativa de (EntropiaSufijo) es
$$
                        \le C\exp\{-c\,(\log n)/k\}.
$$
Para verificar las constantes, en §11.3 se puede tomar $C_q\le C(1+q')$ para $1<q\le2$. Sólo el costo de la parte negativa en $\{L<-1\}$ requiere un factor creciente, y $\sup_{x>0} x e^{-x/q'}=q'/e$. Se usa $q=1+a'/k$ con $a'\le1$, $I\le C k n^{-\zeta}\log(2+n)\le n^{-\zeta/2}$ para $n$ grande y (DensidadVariable). El factor $C(1+k)e^{Ck}$ se absorbe por la restricción en $k$.

Tras revisión independiente, [borde_actividad.md](borde_actividad.md) §9 (SufijoSinLog) permite también retirar el factor logarítmico en (InformacionSufijo) y en (AmpliacionFija) para una pendiente ordinaria. Se codifica cada palabra mediante comparadores independientes del semieje y la suma de los anchos, en vez de codificar las diferencias sitio por sitio.
