# 114 · Comparación de corrientes en dos intervalos de transición

15 de diciembre de 2026, versión 1. Bajo 113 v1 §§1–2 se demuestra una estimación común a los dos campos de esa nota en una sola losa. Se reconstruye revisiones/comparacion_paisaje.md v1 §3, con antecedente en ../avances/auditoria_kpz/prueba/70_interfaces.md. Las medidas que se aproximan en variación total conciernen a una lista finita arbitraria de lecturas. El nivel absoluto se tratará después.

## 1. Enunciado

Sean $0<d\le1$, $C$ cualquiera de los núcleos de 113 en unidades de su duración $d$, $\beta$ un browniano bilateral independiente de varianza dos por unidad, $Y=C\beta$ y $X=Y-\beta$. Para $Q\ge64$ usamos (830) con $D=\sqrt Q/8$ y ponemos $\widehat Y(y)=\beta(y)+\widehat X(y)$ en cualquier lista finita. Sea $\mathcal Y\subset[a,b]$ una parte de la lista que contiene $a,b$, incluso $a=b$. Para un perfil $f$ escribimos
$$
 W(f)=(f(y)-f(a))_{y\in\mathcal Y},\qquad
 D_Q(f)=\big(f(a)-\beta(a-Q),\, W(f),\,\beta(b+Q)-f(b)\big).
$$
Para cada $d,Q$ existe una ley $\rho$ común a los dos campos, independiente del tramo y la lista, tal que si $\check\rho$ es su reflejada respecto de cero,
$$
  \left\|\operatorname{Ley}(D_Q(\widehat Y))
          -\rho\otimes\operatorname{Ley}(W(\beta))\otimes\check\rho
                  \right\|_{\rm TV}
             \le C_j(1+|\mathcal Y|)Q^{-j}\qquad(j\ge1).
 \tag{837}
$$
La norma es el supremo sobre pruebas borelianas de módulo a lo sumo uno. Las mismas cotas valen para las proyecciones. No hay dependencia de $b-a$ ni de las demás observaciones de la lista en el lado derecho.

## 2. Un factor cúbico

Las expresiones exponenciales dentro de esperanzas se usarán como series formales en sus parámetros, salvo mención de una inclinación gaussiana real. Cada cuenta se puede truncar a cualquier grado fijo, usando un grado más antes de derivar. Todos los momentos de las corrientes son finitos por 113 §2. Un error rápido en $L$ significa una cota $C_j L^{-j}$ para cada $j$, por coeficiente, uniforme en $d$. Los grados se fijan antes de elegir los órdenes de momento necesarios.

Sea $\Delta_{a,b}f=f(b)-f(a)$. Escribamos
$$
 \begin{aligned}
   T_L(p,q)&=\exp\{p\Delta_{-L,0}\beta+q\Delta_{0,L}\beta-L(p^2+q^2)\},\\
   H_L(p,q;z)&=\mathbb E\big[T_L(p,q)e^{zX(0)}\big].
 \end{aligned}
$$
Para $L\le L'\le2L$, reemplacemos $X(0)$ en ambas series por la corriente restringida a $[-L,L]$ y truncada como en 113 §2. El error es rápido por Hölder, pues los coeficientes de $T_L,T_{L'}$ tienen normas a lo sumo polinómicas en $L$. Con ese recorte, los incrementos exteriores de $T_{L'}$ son independientes del núcleo y de todo lo que queda, y su inclinación normalizada tiene media uno. Las dos series recortadas coinciden. Por suma en radios diádicos con un paso final entre dos radios comparables hay un límite formal $H$, con error rápido. Se tiene $H(p,q;0)=1$.

El flujo de (829) implica la identidad formal
$$
                       \partial_z H(u,u;0)=u^2.
 \tag{838}
$$
Para justificar las derivadas, tomemos la función real $m_L(u)=\mathbb E[T_L(u,u) X(0)]$ en $|u|\le1$. A $L$ fijo se deriva bajo la integral por integrabilidad gaussiana y Hölder. Comparando $L,L'$ como antes, sustraemos el mismo recorte de radio $L$ cuya media inclinada coincide como función de $u$. Para la ley inclinada a radio $L$, las derivadas de la densidad divididas por ella son polinomios en $L$ y en $\Delta_{-L,L}\beta-4Lu$, normal centrada de varianza $4L$ bajo esa ley. Lo mismo vale con $L'$. Bajo las dos leyes las derivas de la entrada tienen constante de Lipschitz a lo sumo dos, pues se añade $2u x$ truncando $x$ entre los bordes respectivos. Por 113 §2, los errores de recorte son rápidos en cada norma bajo la ley correspondiente. Así las diferencias de todas las derivadas de orden fijo de $m_L,m_{L'}$ son rápidas por Cauchy. Se obtiene convergencia en cada $C^k([-1,1])$. El límite en valores es $u^2$ por (829), porque la entrada de deriva completa da la misma ley en el recorte y el mismo control del error. Tomando derivadas en cero queda (838).

Sea $F(p,q)=H(p,q;p-q)$. Usamos $k=1$ y $k=2$ intervalos consecutivos $[x_{i-1},x_i]$ de longitud $L$, con parámetros $p_i$ y $p_0=p_{k+1}=0$. La inclinación normalizada de sus incrementos de entrada es
$$
              T=\exp\left\{\sum_{i=1}^k
                   (p_i\Delta_{x_{i-1},x_i}\beta-Lp_i^2)\right\}.
$$
Aplicada a los incrementos de salida tiene media uno por (829) en deriva cero. Al sustituir $Y=\beta+X$,
$$
            1=\mathbb E\left[T\prod_{i=0}^k
                        e^{(p_i-p_{i+1})X(x_i)}\right].
 \tag{839}
$$
En esta identidad se localizan las corrientes con (830) a radio $L/8$ en toda la lista. El error es rápido por Cauchy, la cota de probabilidad de fallo y las normas de crecimiento polinómico de los coeficientes. Los incrementos de $T$ fuera de esos entornos se integran a uno. Los grupos de los distintos extremos son independientes, tanto los auxiliares como los incrementos de $\beta$. Dentro de cada esperanza se puede volver a la corriente real con error rápido. Por estacionariedad espacial de los incrementos y del núcleo, el factor del extremo $i$ es $H_{L/8}(p_i,p_{i+1};p_i-p_{i+1})$ salvo tal error.

Pasando al límite en (839) para uno y dos intervalos resulta
$$
          F(0,p)F(p,0)=1,\qquad F(0,p)F(p,q)F(q,0)=1.
$$
Por tanto $F(p,q)=J(p)/J(q)$ donde $J(p)=F(p,0)$ y $J(0)=1$. Derivando respecto de $p$ en $p=q=u$ la derivada de $H$ en el primer argumento se anula porque $H(p,q;0)=1$. Queda $J'(u)/J(u)=u^2$ por (838). La solución formal da
$$
                        F(p,q)=e^{(p^3-q^3)/3}.
 \tag{840}
$$
La deducción determina el signo usando los incrementos de salida en el orden espacial creciente.

## 3. Una prueba boreliana central

En $D_L(Y)=(U,W,V)$ usamos ahora la salida verdadera. Afirmamos que para $|\psi|\le1$ boreliana en el vector central, en cada coeficiente,
$$
 \mathbb E[e^{uU+vV}\psi(W)]
     =e^{L(u^2+v^2)+(u^3-v^3)/3}\,\mathbb E\psi(W(\beta))
             +O_j\big((1+|\mathcal Y|)L^{-j}\big).
 \tag{841}
$$
Normalizamos la inclinación $T$ de la entrada con parámetros $u,v$ en $[a-L,a]$ y $[b,b+L]$. Los respectivos incrementos de salida son independientes entre sí y de los incrementos en el tramo central, por (829). Esto da
$$
 \mathbb E\psi(W(\beta))=
      \mathbb E\big[T e^{-uX(a-L)+vX(b+L)}
                       e^{uX(a)-vX(b)}\psi(W)\big].
$$
Localizamos a radio $L/8$ mediante (830) los dos extremos exteriores y toda la lista central. La prueba cambia sólo si alguna igualdad falla. A cada grado los demás factores tienen normas acotadas por un polinomio en $L$, pues los incrementos del tramo central sólo aparecen dentro de $\psi$. Por Cauchy, la unión de los fallos cuesta a lo sumo ese polinomio por $[C_h(2+|\mathcal Y|)L^{-h}]^{1/2}$ para todo $h$.

Ahora son independientes los dos grupos extremos y el grupo central. Este último usa sólo incrementos en $[a-L/8,b+L/8]$ junto con sus auxiliares. En $T$ se separan las inclinaciones normalizadas sobre las intersecciones con los tres grupos, integrando a uno las restantes. Se obtiene el producto de tres esperanzas. Dentro de cada una se restituyen las corrientes verdaderas con el mismo control. Por (840) el producto exterior da $F(0,u)F(v,0)=e^{(-u^3+v^3)/3}$ salvo error rápido. En la esperanza central, antes de restituir, se puede completar $T$ con las partes omitidas de los dos intervalos por independencia. Restaurando luego las corrientes verdaderas se obtiene, salvo el error indicado,
$$
               e^{-L(u^2+v^2)}\mathbb E[e^{uU+vV}\psi(W)] .
$$
Despejando con el factor exterior y absorbiendo las potencias fijas de $L$ resulta (841).

La conclusión se mantiene con $D_L(\widehat Y)$ usando cualquier acoplamiento de (830) a radio $L/8$ de una lista que incluya a $\mathcal Y$. Basta comparar esta terna con la verdadera por igualdad sobre el éxito en las coordenadas de $\mathcal Y$ y proceder como antes. No se necesita compatibilidad con el acoplamiento de los dos extremos exteriores.

## 4. Dos incrementos normales largos

Tomamos $L=\sqrt Q$. Como ley común para construir la aproximación elegimos la del paisaje dirigido a la duración correspondiente. Sea $Z_1$ de ley $Y(0)-\beta(-L)$ bajo esa elección y $Z_2$ una copia independiente. Con una sola observación y $v=0$, (841) dice que los coeficientes de la serie de momentos de $Z_1$ son los de $e^{Lu^2+u^3/3}$ salvo error rápido. Por tanto la terna independiente
$$
                           (Z_1,W(\beta),-Z_2)
$$
satisface (841), al igual que $D_L(\widehat Y)$ en cualquiera de las dos leyes. Todos los escalares laterales tienen norma de orden $p$ acotada por $C_p\sqrt L$. En los localizados se usan los momentos de la corriente verdadera y la cota $(L/8)^p$ en el fallo de probabilidad rápida.

Los dos incrementos de entrada que se agregan al pasar de $D_L(\widehat Y)$ a $D_Q(\widehat Y)$ están en los intervalos exteriores de longitud $Q-L$. Son independientes entre sí y de toda la terna localizada, aun si se localizaron otros centros fuera del tramo. En efecto los auxiliares son independientes de $\beta$ y sólo se usan aquí sus incrementos en $[a-L,b+L]$. Agregamos dos incrementos con esa misma ley a la terna independiente, independientemente de ella. El resultado para esta última es la ley producto de (837) con
$$
                    \rho=\operatorname{Ley}(Z_1)*N(0,2(Q-L)).
$$

Para comparar tras las dos convoluciones, sea $g$ la densidad de $N(0,2(Q-L)I_2)$. Si $v$ es el vector de escalares antes de suavizar, la expansión de $g(w-v)$ en $v$ hasta grado $m-1$ tiene resto de norma en $L^1(dw)$ a lo sumo $C_m Q^{-m/2}|v|^m$. Es Taylor con resto integral, pues las derivadas de orden $l$ tienen primera norma $\le C_l Q^{-l/2}$ por escala y traslación. Se integra una prueba de la terna de módulo a lo sumo uno contra esta expansión en $w$. Para cada monomio de grado $l<m$ queda una función boreliana del vector central de módulo $\le C_m Q^{-l/2}$. Los momentos multiplicados por esa función se comparan justamente por (841). El coste total es
$$
             C_m Q^{-m/4}+C_{m,k}(1+|\mathcal Y|)Q^{-k/2}
$$
por las cotas de los momentos de orden $m$ y $L=\sqrt Q$. Tomando $m\ge4j$, $k\ge2j$, se obtiene (837). La expansión se aplicó a una densidad normal. No hace falta determinar una ley por su sucesión de momentos.

